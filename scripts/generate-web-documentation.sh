#!/bin/bash
#
# Software Name: OUDS iOS
# SPDX-FileCopyrightText: Copyright (c) Orange SA
# SPDX-License-Identifier: MIT
#
# This software is distributed under the MIT license,
# the text of which is available at https://opensource.org/license/MIT/
# or see the "LICENSE" file for more details.
#
# Authors: See CONTRIBUTORS.txt
# Software description: A SwiftUI components library with code examples for Orange Unified Design System
#

# Controls on script
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# shellcheck source=lib/logging.sh
source "$SCRIPT_DIR/lib/logging.sh"
log_init

# Configuration
# -------------

# More context at:`
# - https://github.com/Orange-OpenSource/ouds-ios/discussions/626
# - https://github.com/Orange-OpenSource/ouds-ios/issues/1649

# Documentation is published to a dedicated GitHub repository (Orange-OpenSource/ouds-ios-documentation)
# on branch "main". GitHub Pages must be configured on this repository, with the custom domain
# $SERVICE_PAGES_DOMAIN pointing to it.

# Services pages (like GitHub Pages) custom subdomain for the CNAME, don't forget to verify it in organization side for security reasons!
# For example, with GitHub pages, given the "ouds-ios-documentation" project for "Orange-OpenSource" organization,
# the custom domain $SERVICE_PAGES_DOMAIN will thus automatically redirect to "orange-opensource.github.io/ouds-ios-documentation".
SERVICE_PAGES_DOMAIN="ios.unified-design-system.orange.com"

# The dedicated GitHub repository hosting the documentation website, and the branch to push to.
DOCUMENTATION_REPO_URL="git@github.com:Orange-OpenSource/ouds-ios-documentation.git"
DOCUMENTATION_REPO_BRANCH="main"

# Files present in the documentation repository that must NEVER be overwritten
# by the generated content. They are the "source of truth" version maintained
# manually in the doc repo. If DocC generated a homonym, it will be discarded.
PROTECTED_FILES=(
    "favicon.ico"
    "favicon.svg"
    "LICENSE"
    "llms.txt"
    "README.md"
    "theme-settings.json"
    ".gitignore"
    ".mailmap"
    "_/logo-OUDS.png"
    "_/screenshot-dark.png"
    "_/screenshot-light.png"
)

# For temporary folders
timestamp=$(date +%s)

# Path where the documentation will be temporary generated
DOCUMENTATION_HTML_LOCATION="/tmp/ouds-docs-$timestamp"

# Path where the dedicated documentation repository will be cloned
DOCUMENTATION_REPO_LOCATION="/tmp/ouds-ios-documentation-$timestamp"

# Assets on the documentation repository live at its root
DOCS_DIRECTORY="$DOCUMENTATION_REPO_LOCATION"

# The ZIP containing the generated sources of documentation (for archive).
DOCUMENTATION_ZIP_NAME="ouds-docs-$timestamp.zip"
DOCUMENTATION_ZIP_LOCATION="/tmp/$DOCUMENTATION_ZIP_NAME"

# Errors management
# -----------------

EXIT_OK=0
EXIT_ERROR_SIG=1
EXIT_NOT_GIT_REPO=2
EXIT_BAD_PARAMETER=3
EXIT_CANNOT_PROCESS=4
EXIT_DOCC_POST_PROCESS_ISSUE=5

on_error_signal() {
    local exit_code=$?
    local line_number=${BASH_LINENO[0]}
    log_error "Command '$BASH_COMMAND' failed at line $line_number (exit code: $exit_code). Exiting ($EXIT_ERROR_SIG)."
    if [[ ${use_git:-0} -eq 1 && -d "$DOCUMENTATION_REPO_LOCATION" ]]; then
        log_info "Removing temporary documentation repository clone at '$DOCUMENTATION_REPO_LOCATION'"
        rm -rf "$DOCUMENTATION_REPO_LOCATION"
    fi
    exit $EXIT_ERROR_SIG
}

trap 'on_error_signal' ERR
trap 'on_error_signal' SIGINT
trap 'on_error_signal' SIGTERM
trap 'on_error_signal' SIGABRT

# Functions
# ---------

clean_directory() {
    if [ -d "$1" ]; then rm -rf "$1"; fi
}

version_documentation_titles() {
    local root=$1 suffix=" (OUDS $2)"
    local bundles=("$root"/js/index.*.js)
    if [[ ${#bundles[@]} -ne 1 || ! -f ${bundles[0]} ]]; then
        log_error "Expected one DocC entry bundle in '$root/js'."
        return $EXIT_DOCC_POST_PROCESS_ISSUE
    fi

    # DocC uses this formatter for document.title, og:title and twitter:title.
    # Leave the site name itself (used by og:site_name) unchanged.
    # Find DocC's title formatter without relying on minified variable names.
    # Require a single match that uses the title parameter as its first item.
    local bundle=${bundles[0]} javascript formatter match title_var site_var rest
    formatter='([[:alpha:]_$][[:alnum:]_$]*)=>\[([[:alpha:]_$][[:alnum:]_$]*),([[:alpha:]_$][[:alnum:]_$]*)\]\.filter\(Boolean\)\.join\(" \| "\)'
    javascript=$(<"$bundle") || return 1
    if [[ ! $javascript =~ $formatter || ${BASH_REMATCH[1]} != "${BASH_REMATCH[2]}" ]]; then
        log_error "Could not recognize the DocC title formatter in '${bundle##*/}'."
        return $EXIT_DOCC_POST_PROCESS_ISSUE
    fi
    match=${BASH_REMATCH[0]} title_var=${BASH_REMATCH[1]} site_var=${BASH_REMATCH[3]}
    rest=${javascript#*"$match"}
    if [[ $rest =~ $formatter ]]; then
        log_error "Found more than one possible DocC title formatter in '${bundle##*/}'."
        return $EXIT_DOCC_POST_PROCESS_ISSUE
    fi

    local js_suffix html_suffix
    js_suffix=${suffix//\\/\\\\}
    js_suffix=${js_suffix//\"/\\\"}
    js_suffix=${js_suffix//$'\n'/\\n}
    js_suffix=${js_suffix//$'\r'/\\r}
    js_suffix=${js_suffix//$'\342\200\250'/\\u2028}
    js_suffix=${js_suffix//$'\342\200\251'/\\u2029}
    html_suffix=${suffix//&/\&amp;}
    html_suffix=${html_suffix//</\&lt;}
    html_suffix=${html_suffix//>/\&gt;}
    javascript="${javascript%%"$match"*}${title_var}=>(${title_var}||${site_var})+\"${js_suffix}\"${rest}"

    # DocC's original filename does not reflect this edit. Add a content hash to
    # the script URL so browsers do not reuse titles from a previous release.
    local checksum bundle_name bundle_src
    checksum=$(printf '%s' "$javascript" | shasum -a 256) || return 1
    bundle_name=${bundle##*/}
    bundle_src="(<script[^>]*[[:space:]]src=[\"']([^\"']*/)?js/${bundle_name//./\\.})[\"']"

    local page contents head script_src title pages=0 complete=0
    # The empty record marks a successful find, whose exit status is otherwise
    # not available to the loop reading its output.
    while IFS= read -r -d '' page; do
        if [[ -z $page ]]; then
            complete=1
            break
        fi
        contents=$(<"$page") || return 1
        head=${contents%%</head>*}
        if [[ ! $head =~ $bundle_src ]]; then
            continue  # Not a DocC page (e.g. the root redirect).
        fi
        script_src=${BASH_REMATCH[1]}
        head="${head%%"$script_src"*}${script_src}?ouds=${checksum:0:16}${head#*"$script_src"}"

        if [[ $contents != *'</head>'* || $head != *'<title>'*'</title>'* ]]; then
            log_error "Could not find a DocC title in the HTML head of '$page'."
            return $EXIT_DOCC_POST_PROCESS_ISSUE
        fi
        # Operator names such as <| can contain literal angle brackets.
        title=${head#*<title>}
        rest=${title#*</title>}
        title=${title%%</title>*}
        if [[ $title == *'<title>'* || $rest == *'<title>'* ]]; then
            log_error "Found more than one title in the HTML head of '$page'."
            return $EXIT_DOCC_POST_PROCESS_ISSUE
        fi
        head="${head%%<title>*}<title>${title%" | Documentation"}${html_suffix}</title>${rest}"
        printf '%s</head>%s' "$head" "${contents#*</head>}" > "$page" || return 1
        ((pages += 1))
    done < <(find "$root" -type f -name '*.html' -print0 && printf '\0')

    if [[ $complete -ne 1 || $pages -eq 0 ]]; then
        log_error "Could not find DocC HTML pages referencing '$bundle_name'."
        return $EXIT_DOCC_POST_PROCESS_ISSUE
    fi
    printf '%s' "$javascript" > "$bundle" || return 1
    log_success "Updated titles in $pages HTML pages and the DocC JavaScript bundle"
}

show_help() {
    echo "This script will generate web files (HTML, CSS, JSON, JavaScript) for online documentation for OUDS iOS Swift Package"
    echo "It can also publish the documentation to the dedicated GitHub repository Orange-OpenSource/ouds-ios-documentation (branch main)."
    printf 'Usage: %s [--help] --libversion=VERSION [--usegit | --nozip]\n\n' "$0"
    echo "Options:"
    echo "  --help                Shows this help message."
    echo "  --libversion=VERSION  Specifies the library version to include in documentation titles (mandatory)."
    echo "  --usegit              Specifies to push documentation to the dedicated repository $DOCUMENTATION_REPO_URL on branch $DOCUMENTATION_REPO_BRANCH (default it does not, only local)."
    echo "  --nozip               Specifies the ZIP archive of the documentation must not be done (by default it is)."
}

# Main
# ----

# Bash parses the entire workflow before main runs. Editing this file during
# DocC generation won't change the commands Bash reads after generation.
main() {

# Step 0 - Prerequisites checks
# -----------------------------

lib_version=""
use_git=0
no_zip=0
keep_generated=1

# Check for command-line arguments
for arg in "$@"; do
    case "$arg" in
        --help)
            show_help
            exit $EXIT_OK
            ;;
        --libversion=*)
            lib_version="${arg#*=}"
            ;;
        --usegit)
            use_git=1
            ;;
        --nozip)
            no_zip=1
            ;;          
        *)
            log_error "Unknown parameter: $arg. Exiting ($EXIT_BAD_PARAMETER)."
            exit $EXIT_BAD_PARAMETER
            ;;
    esac
done

# Get the version of the library to add in documentation titles and commit messages.
if [[ -z "$lib_version" ]]; then
    log_error "Parameter --libversion is mandatory. Exiting ($EXIT_BAD_PARAMETER)."
    exit $EXIT_BAD_PARAMETER
fi

if ! command -v shasum >/dev/null; then
    log_error "shasum is required to update documentation titles. Exiting ($EXIT_CANNOT_PROCESS)."
    exit $EXIT_CANNOT_PROCESS
fi

# Upload to Git repository or not.
log_header "Generate web documentation"
log_detail "Library version" "$lib_version"

if [[ $use_git -eq 1 ]]; then
    log_detail "Publication" "$DOCUMENTATION_REPO_URL ($DOCUMENTATION_REPO_BRANCH)"
else
    log_detail "Publication" "Local only"
fi

# Keep ZIP or not.
if [[ $no_zip -eq 1 ]]; then
    log_detail "ZIP archive" "Disabled"
else
    log_detail "ZIP archive" "$DOCUMENTATION_ZIP_LOCATION"
fi       

if [[ "$use_git" -eq 0 && "$no_zip" -eq 1 ]]; then
    log_warn "Neither publication nor ZIP archiving is enabled; generated files will only be kept locally."
fi

# Ask the user if he/she wants to go further (updating documentation updates the production website).
log_prompt "Do you want to update the documentation? (yes/YES/Y/y):"
read -r answer
if [[ ! -t 0 ]]; then
    printf '\n' >&2
fi
if [[ ! "$answer" =~ ^(yes|YES|Y|y)$ ]]; then
    log_info "Documentation generation cancelled."
    exit $EXIT_OK
else
    log_info "Starting documentation generation; this can take 15 to 20 minutes."
fi

# Step 1 - Git setup (if relevant)
# --------------------------------

if [[ $use_git -eq 1 ]]; then
    log_info "Documentation will be pushed to '$DOCUMENTATION_REPO_URL' on branch '$DOCUMENTATION_REPO_BRANCH'"
    log_info "Please ensure your credentials (SSH, GPG, etc.) are ready to push to this repository."
fi

# Step 2 - Generate the documentation
# -----------------------------------

log_step "Generating web documentation"
log_detail "Output" "$DOCUMENTATION_HTML_LOCATION"

swift package \
    --allow-writing-to-directory "$DOCUMENTATION_HTML_LOCATION" \
    generate-documentation \
    --enable-experimental-combined-documentation \
    --target OUDSThemesContract \
    --target OUDSModules \
    --target OUDSComponents \
    --target OUDSThemesOrange \
    --target OUDSThemesOrangeCompact \
    --target OUDSThemesSosh \
    --target OUDSThemesWhiteLabel \
    --target OUDSThemesWireframe \
    --target OUDSTokensComponent \
    --target OUDSTokensSemantic \
    --target OUDSTokensRaw \
    --target OUDSFoundations \
    --output-path "$DOCUMENTATION_HTML_LOCATION" \
    --transform-for-static-hosting \
    --experimental-transform-for-static-hosting-with-content \
    --warnings-as-errors \
    --symbol-graph-minimum-access-level public

files_count=`find $DOCUMENTATION_HTML_LOCATION -type f | wc -l | xargs`

log_success "Generated $files_count files"

# Step 3 - Add custom assets
# --------------------------

# CNAME for GitHub Pages etc.
if [[ $use_git -eq 1 ]]; then
    log_info "Updating CNAME file"
    echo "$SERVICE_PAGES_DOMAIN" > "$DOCUMENTATION_HTML_LOCATION/CNAME"
    log_success "CNAME updated"
fi

# Step 4 - Add hard-coded redirect URL
# ------------------------------------

# Landing page of generated documentation is broken, real content is in /documentation
# Override this page and force by code redirection
# See Orange-OpenSource/ouds-ios#636, Orange-OpenSource/ouds-ios#1481
echo '<!doctype html><html><head><meta http-equiv="refresh" content="0; URL= https://ios.unified-design-system.orange.com/documentation/"></head><body>Redirecting to https://ios.unified-design-system.orange.com/documentation/</body></html>' > "$DOCUMENTATION_HTML_LOCATION/index.html"

# Update titles in the generated output before copying it for publication or archiving it.
log_step "Adding the library version to documentation titles"
if ! version_documentation_titles "$DOCUMENTATION_HTML_LOCATION" "$lib_version"; then
    log_error "Could not add the library version to documentation titles. Exiting ($EXIT_CANNOT_PROCESS)."
    exit $EXIT_CANNOT_PROCESS
fi

# Step 5 - Clone the dedicated documentation repository (if relevant)
# --------------------------------------------------------------------

# The generated files are copied into a fresh clone of the dedicated documentation repository,
# then committed and pushed on branch $DOCUMENTATION_REPO_BRANCH.

if [[ $use_git -eq 1 ]]; then
    log_step "Cloning documentation repository"
    log_detail "Repository" "$DOCUMENTATION_REPO_URL"
    log_detail "Branch" "$DOCUMENTATION_REPO_BRANCH"

    clean_directory "$DOCUMENTATION_REPO_LOCATION"

    git clone --depth 1 --branch "$DOCUMENTATION_REPO_BRANCH" \
        "$DOCUMENTATION_REPO_URL" "$DOCUMENTATION_REPO_LOCATION"

    log_success "Cloned into '$DOCUMENTATION_REPO_LOCATION'"

    # Git memory boost, applied to the clone (documentation repository can grow large)
    git -C "$DOCUMENTATION_REPO_LOCATION" config pack.windowMemory "100m"
    git -C "$DOCUMENTATION_REPO_LOCATION" config pack.packSizeLimit "100m"
    git -C "$DOCUMENTATION_REPO_LOCATION" config pack.threads "1"
    git -C "$DOCUMENTATION_REPO_LOCATION" config core.packedGitLimit "128m"
    git -C "$DOCUMENTATION_REPO_LOCATION" config core.packedGitWindowSize "128m"
    git -C "$DOCUMENTATION_REPO_LOCATION" config http.postBuffer 524288000

    # git -C "$DOCUMENTATION_REPO_LOCATION" config commit.gpgsign false

    # Clean before all to free memory
    git -C "$DOCUMENTATION_REPO_LOCATION" gc --auto

    log_step "Applying generated documentation"

    # Ensure we have only updated files on destination branch.
    # Supposing all assets are in the branch in root level (/)
    # Do not remove .ico and .sg files ; keep the ones already existing in the branch
    # Do not remove theme-settings.json
    log_info "Cleaning old documentation files"

    # One-line deletion command
    find "$DOCS_DIRECTORY" -mindepth 1 \
        \( -type d -name "css" -o \
        -type d -name "data" -o \
        -type d -name "documentation" -o \
        -type d -name "downloads" -o \
        -type d -name "images" -o \
        -type d -name "videos" -o \
        -type d -name "img" -o \
        -type d -name "index" -o \
        -type d -name "js" \) \
        -exec rm -rf {} + 2>/dev/null || true

    # Specific deletions
    find "$DOCS_DIRECTORY" -maxdepth 1 \
        \( -name "*.jpg" -o -name "*.html" -o -name "CNAME" \) \
        -type f -delete 2>/dev/null || true

    log_success "Cleanup completed"

    # Copy all files from temporary folder to branch (with progress)
    log_info "Copying documentation files (this may take several minutes)..."

    # If available use rsync command
    # Otherwise fallback to cp command
    if command -v rsync &> /dev/null; then    
        rsync -a --info=progress2 "$DOCUMENTATION_HTML_LOCATION/" "$DOCS_DIRECTORY/" || {
            log_warn "rsync failed, falling back to cp"
            cp -r "$DOCUMENTATION_HTML_LOCATION"/* "$DOCS_DIRECTORY"
        }
    else
        if ! cp -r "$DOCUMENTATION_HTML_LOCATION"/* "$DOCS_DIRECTORY" 2>&1; then
            log_error "Copy failed (exit code: $?)"
            log_detail "Source" "$DOCUMENTATION_HTML_LOCATION"
            log_detail "Destination" "$DOCS_DIRECTORY"
            exit $EXIT_CANNOT_PROCESS
        fi
    fi

    log_success "Files copied successfully"


    # It seems there is an issue with references of images
    # Need to copy them also in root images folder at least for landing page
    # See https://github.com/swiftlang/swift-docc/issues/1284
    cp "$DOCS_DIRECTORY/images/OUDSThemesContract/ic_unified_ds.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSThemesContract/ic_design_token_intro.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSThemesContract/ic_theme_intro.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSThemesContract/ic_module_intro.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSThemesContract/ic_component_intro.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSComponents/ic_folder_categories.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSFoundations/ic_layers.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSModules/ic_modular.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSThemesOrange/ic_theme_orange.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSThemesOrangeCompact/ic_theme_orangecompact.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSThemesSosh/ic_theme_sosh.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSThemesWireframe/ic_theme_wireframe.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSThemesWhiteLabel/ic_theme_whitelabel.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSTokensComponent/ic_design_token_figma_component.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSTokensRaw/ic_design_token_figma_raw.png" "$DOCS_DIRECTORY/images"
    cp "$DOCS_DIRECTORY/images/OUDSTokensSemantic/ic_design_token_figma_semantic.png" "$DOCS_DIRECTORY/images"
    
    log_step "Preparing changes (~ $files_count files, this may take time)"

    # Move into the clone so that glob patterns (*.jpg, *.json, *.html) are expanded
    # relative to the documentation repository, not the caller's working directory.
    pushd "$DOCS_DIRECTORY" > /dev/null

    # Protect files that must keep their versioned content (see PROTECTED_FILES).
    # - If the file is tracked in the doc repo -> restore it from HEAD (undo any overwrite)
    # - If the file is not tracked but was produced by DocC -> delete the generated copy
    log_info "Protecting files that must not be overwritten by generated content"
    for f in "${PROTECTED_FILES[@]}"; do
        if git ls-files --error-unmatch -- "$f" > /dev/null 2>&1; then
            git checkout HEAD -- "$f"
            log_success "Restored '$f' from HEAD"
        elif [[ -e "$f" ]]; then
            rm -f "$f"
            log_info "Removed generated (untracked) '$f'"
        else
            log_info "'$f' not present, nothing to do"
        fi
    done

    # Stage every change in the documentation clone:
    #   - new files (css/, data/, documentation/, images/, js/, CNAME, *.html, *.json, *.jpg, …)
    #   - modified files (favicon.ico, favicon.svg, …)
    #   - deleted files (obsolete assets from previous doc versions)
    # The clone is freshly created at the beginning of the script, so nothing parasite
    # can end up here. This avoids maintaining a whitelist that must stay in sync with
    # what "swift package generate-documentation" happens to produce, and fixes previous
    # silent failures caused by non-existent pathspecs (e.g. downloads/ or tutorials/).
    # Use --verbose so the user sees the progress (each file must be hashed by Git);
    # do NOT redirect stderr to /dev/null and do NOT swallow errors, otherwise a failing
    # 'git add' would result in an empty index and a misleading "No changes to commit".
    log_info "Running 'git add -A --verbose' — for ~$files_count files this can take several minutes."
    log_info "Each file must be hashed by Git; progress will scroll below."
    git add -A --verbose
    log_success "Staging completed"

    # Check if changes
    if git diff --cached --quiet; then
        log_warn "No changes to commit"
    else
        changes_count=$(git diff --cached --numstat | wc -l)
        log_success "Staged $changes_count changes"
    fi

    log_step "Committing documentation (credentials may be requested)"
    commit_message=$(printf "docs: update DocC documentation for version v%s (%s)\n\nUpdate documentation website for version v%s of OUDS iOS library (build timestamp %s)\n\nWARNING: This is an automatic commit 🤖" "$lib_version" "$timestamp" "$lib_version" "$timestamp")
    # git commit -m "$commit_message" --no-gpg-sign
    git commit -m "$commit_message"

    log_step "Pushing documentation"
    log_detail "Repository" "$DOCUMENTATION_REPO_URL"
    log_detail "Branch" "$DOCUMENTATION_REPO_BRANCH"
    git push origin "$DOCUMENTATION_REPO_BRANCH"

    popd > /dev/null

else
    log_info "Generated documentation will be kept locally."
fi

# Step 6 - Compress ZIP (if relevant)
# -----------------------------------

# ZIP action must be done before reseting the Git workspace (otherwise everything will be wiped out).
if [[ $no_zip -eq 0 ]]; then
    log_step "Creating documentation ZIP archive"
    zip -r "$DOCUMENTATION_ZIP_LOCATION" "$DOCUMENTATION_HTML_LOCATION"/*
    log_success "Documentation ZIP available at $DOCUMENTATION_ZIP_LOCATION"
fi

# Step 6b - Cleanup temporary documentation repository clone (if relevant)
# ------------------------------------------------------------------------

if [[ $use_git -eq 1 ]]; then
    commit_hash=$(git -C "$DOCUMENTATION_REPO_LOCATION" rev-parse HEAD)
    log_success "Pushed commit '$commit_hash' to '$DOCUMENTATION_REPO_URL' ($DOCUMENTATION_REPO_BRANCH)"
    log_info "Removing temporary documentation repository clone at '$DOCUMENTATION_REPO_LOCATION'"
    clean_directory "$DOCUMENTATION_REPO_LOCATION"
fi

# Step 7 - Metrics and conclusion
# -------------------------------

log_finish "Web documentation generation completed"
log_detail "Files processed" "$files_count"
log_detail "Documentation" "$DOCUMENTATION_HTML_LOCATION"
if [[ $no_zip -eq 0 ]]; then
    log_detail "ZIP archive" "$DOCUMENTATION_ZIP_LOCATION"
fi

exit $EXIT_OK
}

main "$@"
