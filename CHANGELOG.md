# OUDS iOS library changelog

All notable changes to this project will be documented in this file.
The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased](https://github.com/Orange-OpenSource/ouds-ios/compare/4.0.0...develop)

### Changed

- RubyGem `fastlane` from v2.241.2 to v2.243.0
- `excon` transitive RubyGem from v1.12.0 to v1.13g.0
- `Ruby` version from v4.0.9 to v4.0.10 for `build-and-test` and `build-xcframework` workflows
- GitHub Actions `github/codeql-action/upload-sarif` action from v4.39.3 to v4.39.6 for `scorecard` workflow
- GitHub Actions `ossf/scorecard-action` from v2.5.0 to v2.6.0 for `scorecard` workflow
- GitHub Actions `ruby/setup-ruby` action from v1.338.0 to v1.349.0 for `build-and-test` and `build-xcframework` workflows
- GitHub Actions `dependency-review-action` action from v5.0.0 to v5.0.1
- Swift Package `SwiftFormat` from v0.64.6 to v0.64.8

## [4.0.0](https://github.com/Orange-OpenSource/ouds-ios/compare/3.3.0...4.0.0) - 2026-12-14

### Added

-  View modifier `background(_in:fillStyle:)` with OUDS color token (Orange-OpenSource/ouds-ios#1924)
- `action card` component (Orange-OpenSource/ouds-ios#1868)
- `card` component (Orange-OpenSource/ouds-ios#533)
- `OUDSIntentButton` component for App Intent abd Live Activity (Orange-OpenSource/ouds-ios#1919)
- `alert banner` component (Orange-OpenSource/ouds-ios#1665)
- `accessibilityLabel` parameter for `top toolbar` component for `iOS / iPadOS` without large title nor principal item (Orange-OpenSource/ouds-ios#1900)
- `OUDSLineTabs` and `OUDSContainedTabs` for iOS/iPadOS, macOS, tvOS and visionOS, with a data builder, typed selection, four layouts, rich labels, descriptions, trailing badges/tags, skeleton and optional sticky styling
- `OUDSLineTabs` and `OUDSContainedTabs` for iOS/iPadOS, macOS, tvOS and visionOS, with a data builder, typed selection, four layouts, justified and scrollable start-aligned distributions, expandable items, rich labels, descriptions, trailing badges/tags, skeleton and optional sticky styling
- `line tabs` and `contained tabs` components (Orange-OpenSource/ouds-ios#410) 
- `accessibilityLabel` parameter for `top toolbar` component for `iOS / iPadOS` without large title nor principal item (Orange-OpenSourcer/ouds-ios#1900)
- `action list item` component (Orange-OpenSource/ouds-ios#1771)

### Changed

- Rename the `OUDSAlertBanner` types `Layout` and `Alignment` to `HorizontalAlignment` and `VerticalAlignment`, respectively (Orange-OpenSource/ouds-ios#1929)
- `shape` and `size` mutualized within `tag` components 
- **BREAKING**: Rename the four OUDS list styles environment values
- Default brand style for `bullet list` component (Orange-OpenSource/ouds-ios#1877)
- Default status for `alert message` component (Orange-OpenSource/ouds-ios#1875)
- Default size for `icon` and `standard` `badge` components (Orange-OpenSource/ouds-ios#1876)
- Default length for `PIN code input` component (Orange-OpenSource/ouds-ios#1878)
- Default appearance for `tag` component (Orange-OpenSource/ouds-ios#1880)
- Default values and states for `typography` components: `heading`, `body`, `label` (Orange-OpenSource/ouds-ios#1881)
- `alert` component tokens for `Sosh`, `Wireframe` themes (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)
- **BREAKING**: `color` semantic tokens (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)
- **BREAKING**: `switch` component tokens (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)
- **BREAKING**: `line tabs` component tokens (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)
- **BREAKING**: `contained tabs` component tokens (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)
- **BREAKING**: `card` component tokens (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)
- Definition of rounded corners in `tuning` (Orange-OpenSource/ouds-ios#1891)
- Embed tokens library v2.9 (Orange-OpenSource/ouds-ios#1870)

### Fixed

- Change color of `typography` components if disabled or enabled
- Management of `navigationBar` color mode for `colored surface`
- Enable security margin by default for `skeleton` component (Orange-OpenSource/ouds-ios#1879)
- Fix layout of disabled `Button` with strong appearance when on `OUDSColoredSurface` (Orange-OpenSource/ouds-ios#1914)

### Deprecated

- `overlayModalSheet*` and `overlaySticky*` `color` semantic tokens (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)

### Removed

- **BREAKING**: Old cases of `label` for `list item data` without `OUDSTextualContent` parameter
- **BREAKING**: Old cases of `status` for `text input` component without `OUDSTextualContent` parameter
- **BREAKING**: Old cases of `helper text` for `text area` component without `OUDSTextualContent` parameter
- **BREAKING**: Old initializers of `list item data` and `navigation link` components without `OUDSTextualContent` parameter
- **BREAKING**: Old initializers of `radio item` component without `OUDSTextualContent` parameter
- **BREAKING**: Old initializers of `PIN code input` component without `OUDSTextualContent` parameter, status cases
- **BREAKING**: Old initializers of `password input` component without `OUDSTextualContent` parameter
- **BREAKING**: Old initializers of `checkbox item indeterminate` component without `OUDSTextualContent` parameter
- **BREAKING**: Old initializers of `checkbox item` component without `OUDSTextualContent` parameter
- **BREAKING**: Old initializers of `bullet list` component without `OUDSTextualContent` parameter
- **BREAKING**: `overlayFloating` `color` semantic tokens (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)
- **BREAKING**: `size*CursorSelected` and `size*CursorUnselected` `switch` component tokens (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)
- **BREAKING**: `spacePaddingBlockTopHelperText` and `spacePaddingInlineTrailingAction` `text input` component tokens (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)
- **BREAKING**: `colorBgBadgeSafetyArea` `list item` component tokens (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)
- **BREAKING**: `size*Width` `PIN code input` component tokens (tokens library v2.10) (Orange-OpenSource/ouds-ios#1923)

## [3.3.0](https://github.com/Orange-OpenSource/ouds-ios/compare/3.2.0...3.3.0) - 2026-11-13

### Added

- edge to edge support for `control item` and `list item` components (Orange-OpenSource/ouds-ios#1661)
- `OUDSNavigationLink` accepts `OUDSListItemData`, `leading` and `trailing` elements like `OUDSNavigationListItem` (Orange-OpenSource/ouds-ios#1794)
- skeleton state for `pin code input` component (Orange-OpenSource/ouds-ios#1857)
- `line tabs` component tokens (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)
- `contained tabs` component tokens (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)
- `card` component tokens (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)

### Changed

- OS specificities for `navigation link` and `link` components
- Ruby Gem `fastlane` from v2.241.1 to v2.241.2
- `excon` transitive RubyGem from v1.7.3 to v1.12.0
- Swift Package `SwiftFormat` from v0.64.0 to v0.64.6
- `Ruby` version from v4.0.7 to v4.0.9 for `build-and-test` and `build-xcframework` workflows
- GitHub Actions `ruby/setup-ruby` action from v1.331.0 to v1.338.0 for `build-and-test` and `build-xcframework` workflows
- GitHub Actions `github/codeql-action/upload-sarif` action from v4.39.0 to v4.39.3 for `scorecard` workflow
- `font` raw tokens (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)
- `dimension` raw tokens (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)
- `border` semantic tokens for Wireframe theme (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)
- `button` component tokens for Wireframe theme (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)
- **BREAKING**: Semantic tokens of colors (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)
- **BREAKING**: New semantic tokens of spaces (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)
- Icons pack v2.4
- Move to Xcode 27.1 (Orange-OpenSource/ouds-ios#1558)
- **BREAKING**: Update protocol `ColorModeMultipleSemanticTokens` with missing tokens
- **BREAKING**: No more `tuning` possible for `White Label` and `Wireframe` themes (Orange-OpenSource/ouds-ios#1829)

### Fixed

- For PIN code component, the error description should be grouped with the input (Orange-OpenSource/ouds-ios#1847)
- Anchor and width of `bullet list` items to not avoid extra spacing between text and bullets in some layouts

### Deprecated

- `OUDSNavigationLink` initializers with `title` and `LocalizedStringKey` (Orange-OpenSource/ouds-ios#1794)
- `overlayFloating*` semantic tokens of colors (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)
- `spacePaddingBlockTopHelperText` and `spacePaddingInlineTrailingAction` component tokens of `text input` (tokens library v2.8) (Orange-OpenSource/ouds-ios#1829)
- `sizeMinWidth` and `sizeMaxWidth` component tokens of `PIN code input` (tokens library v2.8) (Orange-OpenSource/ouds-ios#1829)
- `colorBgBadgeSafetyArea` component token of `list item` (tokens library v2.8) (Orange-OpenSource/ouds-ios#1829)

### Removed

- **BREAKING**: `familyMonospaceMonaco` font raw tokens (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)
- **BREAKING**: `contentStatusInverse*` and `opacityTransparentInverse*` semantic tokens of colors (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)
- **BREAKING**: `colorContentStatusWarningInverse*Shape` component tokens of `icon` (tokens library v2.8) (Orange-OpenSource/ouds-ios#1856)

## [3.2.0](https://github.com/Orange-OpenSource/ouds-ios/compare/3.1.0...3.2.0) - 2026-10-21

### Added

- Flag for `alert message` and `inline alert` components to disable Voice Over announcements (Orange-OpenSource/ouds-ios#1827)
- `text area` component `textual` helper text and `textualError` status with `OUDSTextualContent` parameter for raw, localized and attributed strings (Orange-OpenSource/ouds-ios#1797)
- `password input` components init with `OUDSTextualContent` parameter for raw, localized and attributed strings in `helperText` (Orange-OpenSource/ouds-ios#1797)
- `text input` components init with `OUDSTextualContent` parameter for raw, localized and attributed strings in `helperText`, and `textualError` status (Orange-OpenSource/ouds-ios#1797)
- `PIN code input` component init with `OUDSTextualContent` parameter for raw, localized and attributed strings in `helperText`, and `textualError` status (Orange-OpenSource/ouds-ios#1797)
- `checkbox item indeterminate` components init with `OUDSTextualContent` parameter for raw, localized and attributed strings in `errorText` (Orange-OpenSource/ouds-ios#1797)
- `radio item` components init with `OUDSTextualContent` parameter for raw, localized and attributed strings in `errorText` (Orange-OpenSource/ouds-ios#1797)
- `checkbox item` components init with `OUDSTextualContent` parameter for raw, localized and attributed strings in `errorText` (Orange-OpenSource/ouds-ios#1797)
- `switch item` components init with `OUDSTextualContent` parameter for raw, localized and attributed strings in `errorText` (Orange-OpenSource/ouds-ios#1797)
- `alert message` components init with `OUDSTextualContent` parameter for raw, localized and attributed strings (Orange-OpenSource/ouds-ios#1797)
- `bullet list` components init with `OUDSTextualContent` parameter for raw, localized and attributed strings (Orange-OpenSource/ouds-ios#1797)
- `list item` components inits with `OUDSTextualContent` parameters for raw, localized and attributed strings (Orange-OpenSource/ouds-ios#1812)
- Flag to display full value instead of bullets in `PIN code input` component (Orange-OpenSource/ouds-ios#1762)
- `Tuning` parameter for Orange, Orange Compact, Wireframe and White Label themes Xcode previews (Orange-OpenSource/ouds-ios#1793)
- Tool to detect public API breakings (Orange-OpenSource/ouds-ios#1800)
- `skeleton` on components (Orange-OpenSource/ouds-ios#1651)
- `categorical tag` component (Orange-OpenSource/ouds-ios#1782)

### Changed

- Ruby Gem `fastlane` from v2.240.1 to v2.241.1
- `excon` transitive RubyGem from v1.7.2 to v1.7.3
- Swift Package `SwiftFormat` from v0.63.1 to v0.64.0
- GitHub Actions `actions/github-script` from v7 to v9 for `check-renovate-dependencies-prs` workflow
- GitHub Actions `ossf/scorecard-action` from v2.4.4 to v2.5.0 for `scorecard` workflow
- GitHub Actions `ruby/setup-ruby` action from v1.327.0 to v1.331.0 for `build-and-test` and `build-xcframework` workflows
- GitHub Actions `actions/upload-artifact` action from v7.0.1 to v7.0.2 for `build-xcframework` and `scorecard` workflows
- GitHub Actions `github/codeql-action/upload-sarif` action from v4.38.2 to v4.39.0 for `scorecard` workflow
- Availability details for Apple platforms on public API (Orange-OpenSource/ouds-ios#1815) 
- Documentation for some components with DSM hyperlinks (Orange-OpenSource/ouds-ios#1813)
- `typography` component to version v1.1.0 (Orange-OpenSource/ouds-ios#1722)
- `alert message` component to version v1.2.0 (Orange-OpenSource/ouds-ios#1659)

### Deprecated

- `OUDSTextArea.HelperText` cases `.plain(_:)` and `.rich(_:)`, and `OUDSTextArea.Status` cases `.error(message:)` and `.richError(message:)`; use `.textual(_:)` and `.textualError(message:)`
- All four `String` / `AttributedString` `helperText` initializers of `OUDSPasswordInput`; use the new unified initializers taking `OUDSTextualContent`
- All four `String` / `AttributedString` `helperText` initializers of `OUDSTextInput`, and `OUDSTextInput.Status` cases `.error(message:)` and `.richError(message:)`; use the new unified initializers taking `OUDSTextualContent` and `.textualError(message:)`
- All three `String` / `AttributedString` / `LocalizedStringKey` `helperText` initializers of `OUDSPinCodeInput`, and `OUDSPinCodeInput.Status` cases `.error(message:)` and `.richError(message:)`; use the new unified initializer taking `OUDSTextualContent` and `.textualError(message:)`
- Both `String` `errorText` initializers of `OUDSCheckboxItemIndeterminate`; use the new unified initializers taking `OUDSTextualContent`
- All four `String` / `AttributedString` `errorText` initializers of `OUDSRadioItem`; use the new unified initializers taking `OUDSTextualContent`
- All four `String` / `AttributedString` `errorText` initializers of `OUDSCheckboxItem`; use the new unified initializers taking `OUDSTextualContent`
- All four `String` / `AttributedString` `errorText` initializers of `OUDSSwitchItem`; use the new unified initializers taking `OUDSTextualContent`
- All eight `String` / `AttributedString` initializers of `OUDSAlertMessage`; use the new unified initializers taking `OUDSTextualContent` for `description` and `bulletList`
- `String`, `AttributedString` and `LocalizedStringKey` initializers of `OUDSBulletList.Item`; use the new unified initializer taking `OUDSTextualContent`
- `OUDSListItemData.Label.text(_:isBold:)`; use `.textual(_:isBold:)` or a string literal instead
- All six `String` / `AttributedString` initializers of `OUDSListItemData`; use the new unified initializers taking `OUDSListItemData.Label` + `OUDSTextualContent`

### Fixed

- Use of `Menlo` font family for `code` typography through update of `familyCode` font semantic token (Orange-OpenSource/ouds-ios#1799)

## [3.1.0](https://github.com/Orange-OpenSource/ouds-ios/compare/3.0.0...3.1.0) - 2026-10-02

### Added

- `White label` theme (Orange-OpenSource/ouds-ios#1772)

### Changed

- Swift Package `SwiftFormat` from v0.63.0 to v0.63.1
- Ruby Gem `fastlane` from v2.240.0 to v2.240.1
- `excon` transitive RubyGem from v1.7.1 to v1.7.2b (CVE-2026-54171)
- `Ruby` version from v4.0.6 to v4.0.7 for `build-and-test` and `build-xcframework` workflows
- GitHub Actions `actions/upload-artifact` action from v4.6.2 to v7.0.1 for `build-xcframework` workflow
- GitHub Actions `github/codeql-action/upload-sarif` action from v4.38.0 to v4.38.2 for `scorecard` workflow
- GitHub Actions `ruby/setup-ruby` action from v1.321.0 to v1.327.0 for `build-and-test` and `build-xcframework` workflows
- `button` component to version v3.4.0 (Orange-OpenSource/ouds-ios#1653)
- Make product exportable and usable as XCFramework for Orange and Sosh themes on iOS (Orange-OpenSource/ouds-ios#1767)
- In `circular progress indicator`, set helper text in two texts to fix alignment (Orange-OpenSource/ouds-ios#1753)
- `list item` component to version v1.2.0 (Orange-OpenSource/ouds-ios#1714)
- Ruby Gem `fastlane` from v2.239.0 to v2.240.0

### Fixed

- For `radio` components, bad color for unselected indicator with Sosh theme (Orange-OpenSource/ouds-ios#1779)
- For `text input` component, the label is duplicated if on two lines (Orange-OpenSource/ouds-ios#1763)
- **BREAKING**: missing `maxWidthBoxedText` token in `SizeMultipleSemanticTokens` (Orange-OpenSource/ouds-ios#1714)
- For `link` component, behavior of `full width` mode and display of `next` and `external` indicators just after last character (Orange-OpenSource/ouds-ios#1748)
- Add back missing token (of v2.6 library) for `alert message` component  

## [3.0.0](https://github.com/Orange-OpenSource/ouds-ios/compare/2.3.0...3.0.0) - 2026-09-10

### Added
    
- Tutorial for themes creation and tokens overrides (Orange-OpenSource/ouds-ios#1547)
- For `list item` components, add an alternative to avatar's badge for Voice Over (Orange-OpenSource/ouds-ios#1716)
- `principal` placement for `toolbar top` component items (Orange-OpenSource/ouds-ios#1721)
- `toast` component tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- `alert message` component tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- `subtitle` on `toolbar top` for iOS lower than 26 or with Liquid Glass disabled (Orange-OpenSource/ouds-ios#1696)
- Support of animated images (GIF, WebP) for `list item` components (Orange-OpenSource/ouds-ios#1706)
- Leading, trailing and bottom slots for `list item` components (Orange-OpenSource/ouds-ios#1568)
- `OUDSAsyncImage` API for cached `AsyncImage` and use inside `list item` components (Orange-OpenSource/ouds-ios#1681)
- Helpers to apply OUDS styles for rich text (Orange-OpenSource/ouds-ios#1682)
- `typography` components (Orange-OpenSource/ouds-ios#1580)
- `list item` component (Orange-OpenSource/ouds-ios#265)
- `linear progress indicator` component (Orange-OpenSource/ouds-ios#1509)
- `circular progress indicator` component (Orange-OpenSource/ouds-ios#409)
- `Tab view` component to use SwiftUI `Tab` API (Orange-OpenSource/ouds-ios#1452)
- `View modifier` to force keyboard closing on tap (Orange-OpenSource/ouds-ios#1530)
- `View modifier` to apply theme to Liquid Glass SwiftUI `TabView` (Orange-OpenSource/ouds-ios#1459)
- `View modifier` to add custom accessibility traits inside `text area` component (Orange-OpenSource/ouds-ios#1597)
- Flag to let `link` component take full width (Orange-OpenSource/ouds-ios#1576)
- Component tokens for `accordions`, `progress indicators` and `typography` components (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- Semantic tokens of `colors` dedicated to AI (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- Components tokens for `list item` (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- Components tokens for `button` dedicated to AI (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)

### Changed

- Onboarding tutorial with OUDS v3.0.0-rc.1
- Discovery tutorial with OUDS v3.0.0-rc.1
- Ruby Gem `fastlane` from v2.237.0 to v2.239.0
- `Ruby` version from v4.0.5 to v4.0.6 for `build-and-test` workflow
- Swift Package `SwiftFormat` from v0.62.1 to v0.63.0
- Swift Package `SwiftLintPlugins` from v0.65.0 to v0.65.1
- GitHub Actions `ossf/scorecard-action` from v2.4.3 to v2.4.4 for `scorecard` workflow
- GitHub Actions `actions/checkout` from v7.0.0 to v7.0.1 for all workflows
- GitHub Actions `github/codeql-action/upload-sarif` from v4.37.0 to v4.38.0 for `scorecard` workflow
- GitHub Action `ruby/setup-ruby` from v1.316.0 to v1.321.0 for `build-and-test` workflow
- Core `grid` raw tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- Core `effect` raw tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- Core `dimension` raw tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- Core `color` raw tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- `space` semantic tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- `size` semantic tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- `effect` semantic tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- `color` semantic tokens for `Orange` theme (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- `color chart` semantic tokens for `Orange` theme (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- `typography` component tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- `button` component tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- **BREAKING**: `alert` component tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- **BREAKING**: `accordion` component tokens (tokens library v2.7.0) (Orange-OpenSource/ouds-ios#1652)
- Loading state of `tag` component with OUDS circular progress indicator (Orange-OpenSource/ouds-ios#1717)
- Loading state of `button` component with OUDS circular progress indicator (Orange-OpenSource/ouds-ios#1695)
- Animations for `progress indicator` components (Orange-OpenSource/ouds-ios#1708)
- Update icons to v2.3.0 (Orange-OpenSource/ouds-ios#1432)
- `progress indicator` components to version 1.2.0 (Orange-OpenSource/ouds-ios#1674)
- `password input` component to version 1.3.1 (Orange-OpenSource/ouds-ios#1526)
- `text input` component to version 1.4.1 (Orange-OpenSource/ouds-ios#1524)
- **BREAKING**: `.percent` helper text of `linear progress indicator` and `circular progress indicator` components now formats the value and its `%` symbol through the localized wording key `core_progressIndicator_percent_value` instead of exposing a `spaceBefore: Bool` parameter, so the typographic rules (symbol, spacing, position) follow the current language (Orange-OpenSource/ouds-ios#1509, Orange-OpenSource/ouds-ios#409)
- `text area` component to version 1.2.1 (Orange-OpenSource/ouds-ios#1527)
- Themes tunings values (Orange-OpenSource/ouds-ios#1669)
- `button` component to version 3.3.0 (Orange-OpenSource/ouds-ios#1583)
- **BREAKING**: `link` component to v2.4.0 (Orange-OpenSource/ouds-ios#1640)
- `suggestion chip` and `filter chip` components to v1.5.0 (Orange-OpenSource/ouds-ios#1588)
- **BREAKING**: `link` component to v2.3.0 (Orange-OpenSource/ouds-ios#1589)
- Detection of forced legacy layout for navigation elements
- **BREAKING**: `.neutral` and `.accent` `badge icon status` signatures
- **BREAKING**: `.neutral` and `.accent` `alert status` parameter name
- **BREAKING**: `.icon` and `.textAndIcon` layouts for `chip picker data` object
- `elevation` semantic tokens for `Orange`, `Orange Compact`, `Sosh` and `Wireframe` themes (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- `color` semantic tokens for `Orange`, `Orange Compact`, `Sosh` and `Wireframe` themes (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- `link` component tokens for `Sosh` theme (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- `button` component tokens for `Orange Compact` theme (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- `alert` component tokens for `Sosh` and `Wireframe` themes (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- `text input` component tokens for `Sosh` theme (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- `text area` component tokens for `Orange`, `Orange Compact`, `Sosh` and `Wireframe` themes (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- **BREAKING**: Components token for `tag` component  (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- **BREAKING**: Components token for `link` component  (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- **BREAKING**: Components token for `icon` component  (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)
- **BREAKING**: Components token for `button` component  (tokens library v2.6.0) (Orange-OpenSource/ouds-ios#1579)

### Fixed

- Broken size of the `circular progress indicator` with helper text (Orange-OpenSource/ouds-ios#1755)
- Erratic focus flickering between fields when typing in `PIN code input` component (Orange-OpenSource/ouds-ios#1744)
- Vocalization of accessibility trait for `navigation list item` component (Orange-OpenSource/ouds-ios#1718)
- Vocalization of `warning` and `negative` statuses of `progress indicators` components (Orange-OpenSource/ouds-ios#1697)
- Vocalization of `progress indicators` components (Orange-OpenSource/ouds-ios#1698)
- Use of asset for typography heading marker (Orange-OpenSource/ouds-ios#1689)
- Adjust title color on toolbar bar top when content color change (Orange-OpenSource/ouds-ios#1563)
- Truncated title on `tab bar` focused item when using *Full Keyboard Access* (Orange-OpenSource/ouds-ios#1641)
- `Voice Over` announcement of displayed `alert` component (Orange-OpenSource/ouds-ios#1491)
- Usage of `PIN code input` with *Full Keyboard Access* (Orange-OpenSource/ouds-ios#1631)
- Usage of `password input` with *Full Keyboard Access* (Orange-OpenSource/ouds-ios#1533)
- Usage of `text input` with *Full Keyboard Access* (Orange-OpenSource/ouds-ios#1562)
- Vocalization priority for `alert message` components and usage with *Full Keyboard Access* (Orange-OpenSource/ouds-ios#1564)
- `PIN code input` component usage with Voice Over (Orange-OpenSource/ouds-ios#1529)
- Missing `badges` on `toolbar top` component for app on iOS 27 with Xcode 26.5 and disabled Liquid Glass configuration (Orange-OpenSource/ouds-ios#1623)
- Missing "core_common_back" localized string for `back` button of `toolbar top` component (Orange-OpenSource/ouds-ios#1577)
- For `alert` components, add default vocalisation on "info" status (Orange-OpenSource/ouds-ios#1561)
- Icon assets for unordered `bullet list` item not displayed (Orange-OpenSource/ouds-ios#1615)

### Removed

- **BREAKING**: `forceOUDSLegacyTabBar` and `OUDSLegacyTabBarModifier`, for `forceOUDSLegacyLayout` and `OUDSLegacyLayoutModifier`
- **BREAKING**: Deprecated `OUDSBadge` API
- **BREAKING**: Deprecated type `OUDSIcon`
- **BREAKING**: Deprecated initializers for `button`, `checkbox`, `chips`, `radio`, `switch`, `checkbox`, `text input`, `badge`, `link`, `tag` components
- **BREAKING**: Component tokens of `control item` component (Orange-OpenSource/ouds-ios#1579)
- **BREAKING**: Component tokens of `expand link` component (Orange-OpenSource/ouds-ios#1579)

### Security

- `excon` transitive RubyGem from v0.112.0 to v1.7.1 (CVE-2026-54171)
- `json` transitive RubyGem from v2.20.0 to v2.21.2 (CVE-2026-71847)

## [2.3.0](https://github.com/Orange-OpenSource/ouds-ios/compare/2.2.0...2.3.0) - 2026-07-09

### Added

- Open API to use easily fixed and scaled icons, and interactions layers (Orange-OpenSource/ouds-ios#1569)
- Skill to create local theme
- Migration skill for AI agents
- Use of original image possible for components with icons (Orange-OpenSource/ouds-ios#1511)
- View modifier to fill colors on `Shape`
- Helper to register local fonts configurations for custom themes

### Changed

- Ruby Gem `fastlane` from v2.236.1 to v2.237.0
- Ruby Gem `json` from v2.19.9 to v2.20.0
- Swift Package `SwiftFormat` from v0.61.1 to v0.62.1
- Swift Package `SwiftLintPlugins` from v0.63.3 to v0.65.0
- GitHub Action `ruby/setup-ruby` from v1.313.0 to v1.316.0 for `build-and-test` GitHub Actions workflow
- GitHub Actions `github/codeql-action/upload-sarif` from v4.36.2 to v4.37.0 for `scorecard` workflow
- GitHub Actions `checkout` from v6.0.2 to v6.0.3 for all workflows

### Deprecated

- Components with several configuration parameters for images (Orange-OpenSource/ouds-ios#1511)

## [2.2.0](https://github.com/Orange-OpenSource/ouds-ios/compare/2.1.0...2.2.0) - 2026-06-18

### Added

- Helper to forge a font object with OUDS typography tokens (Orange-OpenSource/ouds-ios#1550)
- Flag to limit the height of the `text area` component (Orange-OpenSource/ouds-ios#1528)
- `View modifier` for fonts using only token (Orange-OpenSource/ouds-ios#1534)

### Changed

- `fastlane` RubyGem from v2.235.10 to v2.236.1
- `json` RubyGem from v2.19.7 to v2.19.9
- `github/codeql-action/upload-sarif` action from v4.36.1 to v4.36.2 for `scorecard` GitHub Actions workflow
- `checkout` action from v6.0.2 to v6.0.3 for all GitHub Actions workflows
- `ruby/setup-ruby` action from v1.310.0 to v1.313.0 for `build-and-test` GitHub Actions workflow
- `badge` components with dedicated API and version 1.3 for `badge icon` (Orange-OpenSource/ouds-ios#1439)

### Fixed

- `tab bar` layout is broken for iOS 27 (Orange-OpenSource/ouds-ios#1557)
- Label and description of `alert message` component not vocalized together (Orange-OpenSource/ouds-ios#1552)

### Deprecated

- `badge` umbrella component managing the three variants (Orange-OpenSource/ouds-ios#1439)

## [2.1.0](https://github.com/Orange-OpenSource/ouds-ios/compare/2.0.0...2.1.0) - 2026-06-02

### Added

- SKILL file to convert Figma tokens to Swift tokens
- Public name of themes provided by OUDS

### Changed

- `fastlane` gem from v2.233.1 to v2.235.0
- `json` RubyGem from v2.19.5 to v2.19.7
- `SwiftLintPlugins` Swift package from v0.63.2 to v0.63.3
- `Ruby` version from v4.0.3 to v4.0.5 for `build-and-test` workflows
- `gitleaks/gitleaks-action` action from v2.3.9 to v3.0.0 for `gitleaks` workflow
- `ruby/setup-ruby` action from v1.306.0 to v1.310.0 for `build-and-test` workflow
- `actions/dependency-review-action` action from v4.9.0 to v5.0.0 for `dependency-review` workflow
- `github/codeql-action/upload-sarif` action from v4.35.3 to v4.36.1 for `scorecard` workflow
- Definition of SKILL files to be available on *skills.sh* registry
- Duration of animation for selected tab indicator of `tab bar` component
- Tokens documentation with final values described in comments
- `text area` component (Orange-OpenSource/ouds-ios#1448)
- `text input` component typography with label moderate typography for texts (Orange-OpenSource/ouds-ios#1446)
- `password input` component typography with label moderate typography for texts (Orange-OpenSource/ouds-ios#1443)
- `PIN code input` component with new typography (Orange-OpenSource/ouds-ios#1444)
- `bullet list` component can use rich text if bold or not (Orange-OpenSource/ouds-ios#1440)
- `tag` component with label medium moderate typography for text for small size (Orange-OpenSource/ouds-ios#1449)
- `filter chip` and `suggestion chip` components with label medium moderate typography for text (Orange-OpenSource/ouds-ios#1441)
- `input tag` component with label medium moderate typography for text (Orange-OpenSource/ouds-ios#1450)
- `control item` component token renamed `spacePaddingBlockDensityCompactTopAlignmentTopTextContainer`

### Fixed

- Duplicated dimensions tokens provider for themes definitions (Orange-OpenSource/ouds-ios#1539)

### Deprecated

- `control item` component token `spacePaddingBlockDensityCompactTopAlignmentTopText_container`

## [2.0.0](https://github.com/Orange-OpenSource/ouds-ios/compare/1.4.0...2.0.0) - 2026-05-07

### Added

- **BREAKING**: Rich text support for `alert message`, `bullet list`, `switch item`, `radio item`, `checkbox item`, `text area`, `text input`, `password input`, `PIN code input` components (Orange-OpenSource/ouds-ios#1405)
- **BREAKING**: `badge` on `toolbar` components items with icons (Orange-OpenSource/ouds-ios#1398)

### Changed

- `github/codeql-action/upload-sarif` action from v4.35.2 to v4.35.3 for `scorecard` workflow
- `swift-docc-plugin` Swift package from v1.4.6 to v1.5.0
- `SwiftFormat` Swift package plugin from v0.61.0 to v0.61.1
- `Ruby` version from v4.0.2 to v4.0.3 for `build-and-test` workflows
- `fastlane` gem from v2.232.2 to v2.233.1
- `actions/upload-artifact` action from v7.0.0 to v7.0.1 for `scorecard` workflow
- `json` RubyGem from v2.19.3 to v2.19.5
- `ruby/setup-ruby` action from v1.301.0 to v1.306.0 for `build-and-test` workflow
- `link` component to center the indicator on multiline (Orange-OpenSource/ouds-ios#1482)
- URL redirection for documentation (Orange-OpenSource/ouds-ios#1481)
- Move from Xcode 26.3 to Xcode 26.4, and Swift 6.2 to Swift 6.3 (Orange-OpenSource/ouds-ios#1356)
- **BREAKING**: Update of tokens (tokens libraries v2.5.0) (Orange-OpenSource/ouds-ios#1473)
- **BREAKING**: Update of tokens (tokens libraries v2.4.0) (Orange-OpenSource/ouds-ios#1437)

### Fixed

- Overlay items of `tab bar` component still displayed even if hidden for disabled Liquid Glass for deep navigations app (Orange-OpenSource/ouds-ios#1490) 
- Missing error vocalization with Voice Over for `switch item` component (Orange-OpenSource/ouds-ios#1484)
- Overlay items of `tab bar` component still displayed even if hidden for disabled Liquid Glass (Orange-OpenSource/ouds-ios#1434)
- Selected tab indicator in `tab bar` component if Liquid Glass not applied (Orange-OpenSource/ouds-ios#1428)

### Removed

- **BREAKING**: Old methods prefixed by `ouds`
- **BREAKING**: `UnorderedIcon` type
- **BREAKING**: `OUDSBulletList.UnorderedAsset.free` case
- **BREAKING**: `OUDSCheckboxItem(isOn:)`, `OUDSRadioItem(isOn:)`, `OUDSCheckboxItemIndeterminate(selection:)` inits
- **BREAKING**: `OUDSTabBar(selected:count)` init

## [1.4.0](https://github.com/Orange-OpenSource/ouds-ios/compare/1.3.0...1.4.0) - 2026-04-15

### Added

- Support of disabled `Liquid Glass` for `tab bar` and `toolbar` components (Orange-OpenSource/ouds-ios#1408)
- `toolbar top` and `toolbar bottom` components (Orange-OpenSource/ouds-ios#1174)
- `text area` component (Orange-OpenSource/ouds-ios#543)
- `PIN code input` component (Orange-OpenSource/ouds-ios#998)
- Agentic AI dedicated files (Orange-OpenSource/ouds-ios#1399)
- `borderDefault()` view modifier helper to apply a default border using default tokens from the current theme (Orange-OpenSource/ouds-ios#1379)
- `LocalizedStringKey` and `Bundle` initializers for components using `String` for texts and accessibility labels (Orange-OpenSource/ouds-ios#1366)
- `oudsTintColor` view modifier helper to apply tint color from a `MultipleColorSemanticToken` (Orange-OpenSource/ouds-ios#1370)
- `verbose` flag on `OUDSLogger` to suppress debug and log messages by default (Orange-OpenSource/ouds-ios#1365)

### Changed

- `SwiftFormat` Swift package plugin from v0.60.1 to v0.61.0
- `github/codeql-action/upload-sarif` action to v4.35.2 for `scorecard` workflow
- `faraday` transitive gem from 1.10.5 to 2.14.1
- `json` RubyGem from v2.19.2 to v2.19.3
- `ruby/setup-ruby` action from v1.296.0 to v1.301.0 for `build-and-test` workflow
- `tab bar` component initialization (Orange-OpenSource/ouds-ios#1373)
- Optimization of public API (frozen structs and enums, inlinable properties) (Orange-OpenSource/ouds-ios#1382)
- Improve documentation (Orange-OpenSource/ouds-ios#1286)
- Update illustrations in documentation for `alert message` component (Orange-OpenSource/ouds-ios#1359)
- View modifiers and methods prefixed by `ouds` are replaced by same names without such `ouds` (Orange-OpenSource/ouds-ios#1346)
- Move from Xcode 26.2 to Xcode 26.3 (Orange-OpenSource/ouds-ios#1375)

### Fixed

- Vocalization and management of focus for `PIN code input` component (Orange-OpenSource/ouds-ios#1409)
- Vocalization for content of `password input` component (Orange-OpenSource/ouds-ios#1406)
- Accessibility label for `alert` components for `warning` and `negative` statuses (Orange-OpenSource/ouds-ios#1407)
- Accessibility hint for double-tap to unselect action for `filter chip` component (Orange-OpenSource/ouds-ios#1277)

## [1.3.0](https://github.com/Orange-OpenSource/ouds-ios/compare/1.2.0...1.3.0) - 2026-03-26

### Added
 
- Tutorial for onboardings and meetups (Orange-OpenSource/ouds-ios#1336)
- View helpers to use scaled spaces tokens to add padding and for HStack/VStack (Orange-OpenSource/ouds-ios#1324)
- GitHub Copilot instructions file for maintainers and contributors (Orange-OpenSource/ouds-ios#1314)
- Helper to apply grid margin on views (Orange-OpenSource/ouds-ios#1317)
- `inline alert` component (Orange-OpenSource/ouds-ios#1307)
- `alert message` component (Orange-OpenSource/ouds-ios#1159)

### Changed

- `SwiftFormat` Swift package plugin from v0.59.1 to v0.60.1
- `fastlane` gem from v2.232.1 to v2.232.2
- `ruby/setup-ruby` action from v1.288.0 to v1.296.0 for `build-and-test` workflow
- `Ruby` version from v4.0.1 to v4.0.2 for `build-and-test` workflows
- `actions/upload-artifact` action from v6.0.0 to v7.0.0 for `scorecard` workflow
- `actions/dependency-review-action` action from v4.8.2 to v4.9.0 for `dependency-review` workflow
- `github/codeql-action/upload-sarif` action to v4.34.1 for `scorecard` workflow
- Selected tab animation for `tab bar component` (iOS 18 and older) (Orange-OpenSource/ouds-ios#1351)
- `alert message` component with new label colors (Orange-OpenSource/ouds-ios#1342)
- Rename in `bullet list` component API "unordered icon" to "unordered asset" (Orange-OpenSource/ouds-ios#1326)
- AGENTS.md file to focus only on users (Orange-OpenSource/ouds-ios#1341)
- Signatures of control-item-based components (Orange-OpenSource/ouds-ios#1314)

### Fixed

- Size of loader for `button` component (Orange-OpenSource/ouds-ios#1296)
- Size of the bullet for unordered and bare `bullet list` component (Orange-OpenSource/ouds-ios#1300)

### Security

- `json` transitive gem from 2.18.1 to 2.19.2 (CVE-2026-33210)
- `faraday` transitive gem from 1.8.0 to 1.10.5 (CVE-2026-25765)

## [1.2.0](https://github.com/Orange-OpenSource/ouds-ios/compare/1.1.0...1.2.0) - 2026-02-12

### Added

- `password input` component (Orange-OpenSource/ouds-ios#997)
- `bullet list` component (Orange-OpenSource/ouds-ios#513)

### Changed

- `SwiftFormat` Swift package plugin from v0.59.0 to v0.59.1
- `ruby/setup-ruby` action from v1.286.0 to v1.288.0 for `build-and-test` workflow
- `github/codeql-action/upload-sarif` action for `scorecard` workflow
- Swift package `swift-docc-plugin` from v1.4.5 to v1.4.6
- Update `fastlane` gem from v2.231.1 to v2.232.1
- **BREAKING**: Rename of *Orange Business Tools*  theme to *Orange Compact* (Orange-OpenSource/ouds-ios#1292)


## [1.1.0](https://github.com/Orange-OpenSource/ouds-ios/compare/1.0.0...1.1.0) - 2026-01-27

### Added

- Helpers to apply themes on Xcode Previews (Orange-OpenSource/ouds-ios#1268)
- Flag to let `button` takes the screen full width (Orange-OpenSource/ouds-ios#1252)
- Stop animation of switch if defined in accessibility settings (Orange-OpenSource/ouds-ios#660)
- Display in logs components versions
- Python script to find dead / unused tokens (Orange-OpenSource/ouds-ios#1237)

### Changed

- `ruby/setup-ruby` action from v1.271.0 to v1.286.0 for `build-and-test` workflow
- `Ruby` version from v3.4.8 to v4.0.1 for `build-and-test` workflows
- `SwiftLintPlugins` Swift package from v0.62.2 to v0.63.2
- `github/codeql-action/upload-sarif` action for `scorecard` workflow
- Gem `fastlane` gem from v2.230.0 to v2.231.1
- GitHub Actions `checkout` from v6.0.1 to v6.0.2 for all workflows
- Swift package `SwifFormat` from v0.58.7 to v0.59.0
- macOS 13 support
- Cover crash cases on test suites (Orange-OpenSource/ouds-ios#1255)
- Update definitions of components using DSM definitions (Orange-OpenSource/ouds-ios#1238) 
- Move from Xcode 26.1.1 to Xcode 26.2 (Orange-OpenSource/ouds-ios#1246)
- Move from Xcode 26.0 to Xcode 26.1.1 (Orange-OpenSource/ouds-ios#1209)
- Unused `status` and `size` properties of `badge` component (count and icon variants) removed (Orange-OpenSource/ouds-ios#1233)
- Various cleanings in the documentation
- Update constants file with versions values in comments for documentation
- Display tokens libraries versions in themes Swift files
- Update README with reference to AGENTS.md file
- **BREAKING**: Rename component tokens `buttonBorder*` to `border*`
- **BREAKING**: Rename some multiple token objects (from plural to singular form)
- Use `DynamicTypeSize` instead of `ContentSizeCategory` (Orange-OpenSource/ouds-ios#1187)

### Removed

- **BREAKING**: Experimental UIKit backports with wrapped SwiftUI components

### Fixed

- No more color scheme update because of cycle in attribute graph (Orange-OpenSource/ouds-ios#1271)
- Cycle in attribute graph with OUDS tab bar and Xcode 26.2 (Orange-OpenSource/ouds-ios#1247) (Orange-OpenSource/ouds-ios#1249)

## [1.0.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.22.0...1.0.0) - 2025-12-18

### Added

- `tab bar` component (Orange-OpenSource/ouds-ios#1135)
- `constrainedMaxWidth` parameter to `control items` and `text input` components (Orange-OpenSource/ouds-ios#1211)

### Changed

- `Ruby` version from v3.4.7 to v3.4.8 for `build-and-test` workflows
- `actions/upload-artifact` action from v5.0.0 to v6.0.0 for `scorecard` workflow
- `ruby/setup-ruby` action from v1.268.0 to v1.271.0 for `build-and-test` workflow 
- GitHub Actions `checkout` from v6.0.0 to v6.0.1 for all workflows
- `github/codeql-action/upload-sarif` action for `scorecard` workflow
- Swift package `SwifFormat` from v0.58.6 to v0.58.7
- Define timeout of 1 hour for all GitHub Actions workflows
- Color semantic tokens (Orange-OpenSource/ouds-ios#1206)
- Update wording keys and translations (Orange-OpenSource/ouds-ios#1200)
- Update icons to v1.4.0 (Orange-OpenSource/ouds-ios#1193)
- References to DSM documentation (Orange-OpenSource/ouds-ios#1210) (Orange-OpenSource/ouds-ios#1212)
- Update `switch` components to v1.5.0 (Orange-OpenSource/ouds-ios#1138)
- Update `radio` components to v1.4.0 (Orange-OpenSource/ouds-ios#1139)
- Update `checkbox` components to v2.4.0 (Orange-OpenSource/ouds-ios#1137)
- Read only variant for `checkbox` and  `checkbox indeterminate` components (Orange-OpenSource/ouds-ios#1137)

### Fixed

- Accessibility hint on placeholder if no helper text in `text input` (Orange-OpenSource/ouds-ios#1083)
- Separate label from trait, state, value and error message in `text input`, `checkbox`, `radio` and `switch` (Orange-OpenSource/ouds-ios#1188)
- The warning icon for Orange theme is not the right one used on `tag` and `badge` (Orange-OpenSource/ouds-ios#1219)
- Icon not shown for negative `tag` and `badge` types (Orange-OpenSource/ouds-ios#1216)
- Missing accessibility label for badge `standard` and `count` types (Orange-OpenSource/ouds-ios#1060) (Orange-OpenSource/ouds-ios#1222)
- Set own accessibility label to trailing action in `TextInput` (Orange-OpenSource/ouds-ios#1087)
- Scale icons with information for tag and badge components (Orange-OpenSource/ouds-ios#1179)

## [0.22.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.21.0...0.22.0) - 2025-11-28

### Added

- `bar` component tokens (Orange-OpenSource/ouds-ios#1169)
- `effect` raw and semantic tokens (Orange-OpenSource/ouds-ios#1169)
- Icon flip option for `text input` component trailing action (Orange-OpenSource/ouds-ios#1041)
- Icon flip option for `button` component (Orange-OpenSource/ouds-ios#1124)
- Support for `watchOS` (Orange-OpenSource/ouds-ios#1110)
- Support for `tvOS` (Orange-OpenSource/ouds-ios#1109)

### Changed

- `github/codeql-action/upload-sarif` action for `scorecard` workflow
- `ruby/setup-ruby` action from v1.267.0 to v1.268.0 for `build-and-test` workflow 
- GitHub Actions `checkout` from v5 to v6 for all workflows
- Gem `fastlane` gem from v2.228.0 to v2.229.1
- `Wireframe` color raw tokens names
- `Wireframe` theme `border` semantic tokens (tokens libraries System v2.3) (Orange-OpenSource/ouds-ios#1158)
- `size` semantic tokens (tokens libraries System v2.3) (Orange-OpenSource/ouds-ios#1158)
-  Update `badge` to use internal icons for some status (Orange-OpenSource/ouds-ios#1136)
- `SwiftFormat` Swift package plugin from v0.58.5 to v0.58.6
- `actions/dependency-review-action` action from v4.8.1 to v4.8.2 for `dependency-review` workflow
- `color` semantic tokens (tokens libraries Core v1.9, System v2.2)
- `icon` component tokens (tokens libraries Core v1.9, System v2.2)
- `control item` component tokens (tokens libraries Core v1.9, System v2.2) 
- Update `text input` to display the label on two lines and in the middle when no placeholder and one line at top otherwise (Orange-OpenSource/ouds-ios#1086)

### Fixed

- Switch control cannot be toggled by swipe (Orange-OpenSource/ouds-ios#995)
- Fonts and typography not applied (Orange, Sosh, Wireframe) on watchOS (Orange-OpenSource/ouds-ios#1142)
- Fonts and typography not applied (Orange, Sosh, Wireframe) on tvOS (Orange-OpenSource/ouds-ios#1145)
- Typography with line height token and dedicated line spacing and paddings (Orange-OpenSource/ouds-ios#594)
- Font composite tokens and typography
- PostScript rules for typographies
- `font` composite semantic tokens
- View modifiers for typography 
- `font` composite raw tokens
- Keyboard focus and VoiceOver focus issue on chip component (Orange-OpenSource/ouds-ios#914)
- `outlined` default value for `radio item` component

## [0.21.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.20.0...0.21.0) - 2025-11-05

### Added

- Add umbrella Swift Package product to wrap all others (Orange-OpenSource/ouds-ios#1117)
- GitHub Actions workflow to move the SNAPSHOT tag
- Display in standard ouput information message about tokens libraries versions in use
- Support for `visionOS` (Orange-OpenSource/ouds-ios#1102) 
- Support for `macOS` (Orange-OpenSource/ouds-ios#1102) 
- `input tag` component (Orange-OpenSource/ouds-ios#917)
- Swift DocC tutorial (Orange-OpenSource/ouds-ios#919)

### Changed

- `github/codeql-action/upload-sarif` action for `scorecard` workflow
- `actions/upload-artifact` action from v4.6.2 to v5.0.0 for `scorecard` workflow
- `ruby/setup-ruby` action from v1.26.0 to v1.267.0 for `build-and-test` workflow 
- `SwiftLintPlugins` Swift package from v0.62.1 to v0.62.2
- `SwiftFormat` Swift package from v0.58.3 to v0.58.5
- Update `button` component to version v3.2.0 (Orange-OpenSource/ouds-ios#1034)
- Update `badge` component to version v1.2.0 (Orange-OpenSource/ouds-ios#1043)
- Reduce number of imports by using higher level Swift Package product (Orange-OpenSource/ouds-ios#1117)
- Shorten names of raw, semantic and components tokens and associated modifiers (Orange-OpenSource/ouds-ios#1030)
- Update `radio item` component to v1.3.0 (Orange-OpenSource/ouds-ios#1072)
- Update `switch item` component to v1.4.0 (Orange-OpenSource/ouds-ios#1071)
- Update `checkbox item` component to v2.3.0 (Orange-OpenSource/ouds-ios#1069)
- Provide predefined icons for `OUDSTag` components (Orange-OpenSource/ouds-ios#912)
- Update `tag` component to version 1.4 (Orange-OpenSource/ouds-ios#1037)
- Update `tag` component to version 1.3 (Orange-OpenSource/ouds-ios#945)
- Expose dimensions for pickers components (Orange-OpenSource/ouds-ios#1080)
- Update `link` component version (Orange-OpenSource/ouds-ios#1035)
- `Color` `Wireframe` raw tokens (tokens library v1.8.0) (Orange-OpenSource/ouds-ios#1070)
- `Color` `OUDS` raw tokens (tokens library v1.8.0) (Orange-OpenSource/ouds-ios#1070)
- `Opacity` semantic tokens (tokens library v1.8.0) (Orange-OpenSource/ouds-ios#1070)
- `Border` semantic tokens for `Sosh` and `Wireframe` themes (tokens library v1.8.0) (Orange-OpenSource/ouds-ios#1070)
- `Button` component tokens for `Sosh` theme (tokens library v1.8.0) (Orange-OpenSource/ouds-ios#1070)
- `Switch` component tokens for `Orange`, `Orange Business Tools` and `Sosh` themes (tokens library v1.8.0) (Orange-OpenSource/ouds-ios#1070)
- `Icon` component tokens for `Orange`, `Sosh` and `Wireframe` themes (tokens library v1.8.0) (Orange-OpenSource/ouds-ios#1070)
- `Color` semantic tokens (tokens library v1.8.0) (Orange-OpenSource/ouds-ios#1070)
- `Control item` component tokens (tokens library v1.8.0) (Orange-OpenSource/ouds-ios#1070)
- Update `text input` component to display error message if error, and display suffix/prefix even if placeholder empty (Orange-OpenSource/ouds-ios#1063)

### Removed

- `periphery` workfow on GitHub Actions

### Fixed

- Apply rounded corners for hover and pressed states of radio button and checkbox components (Orange-OpenSource/ouds-ios#1078)

## [0.20.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.19.0...0.20.0) - 2025-10-15

### Added

- `icon` component tokens
- `expand link` component tokens
- `text input` component (Orange-OpenSource/ouds-ios#406)
- `body moderate` and `label moderate` typography and tokens (Orange-OpenSource/ouds-ios#1003)
- Management of `Helvetica Neue Arabic` font family (Orange-OpenSource/ouds-ios#1006)
- UIKit experimental backports for `button`, `tag`, `badge`, `horizontal divider`, `vertical divider`, `link`, `suggestion chip`, `filter chip`, `checkbox`, `checkbox indeterminate`, `checkbox item`, `radio`, `radio item`, `switch` and `switch item` components
- Apply `Helvetica Neue` font family for themes `Orange`, `Orange Inverse` and `Orange Business Tools` (Orange-OpenSource/ouds-ios#965)
- Predefined theme tuning for Orange Business and Orange France

### Changed

- `SwiftLintPlugins` Swift package from v0.61.0 to v0.62.1
- `Ruby` version from v3.3 to v3.4.7 for `build-and-test` and `periphery` workflows
- `ruby/setup-ruby` action from v1.263.0 to v1.265.0 for `build-and-test` and `periphery` workflows 
- `ossf/scorecard-action` action from v2.4.2 to v2.4.3 for `scorecard` workflow
- `actions/dependency-review-action` action from v4.7.3 to v4.8.1 for `dependency-review` workflow
- `github/codeql-action/upload-sarif` action from v3 to v4 for `scorecard` workflow
- `SwiftFormat` Swift package from v0.58.0 to v0.58.3
- `Wireframe color raw` tokens (tokens library v1.7.0) (Orange-OpenSource/ouds-ios#1031)
- `Sosh color raw` tokens (tokens library v1.7.0) (Orange-OpenSource/ouds-ios#1031)
- `Font` semantic tokens for `Sosh` theme (tokens library v1.7.0) (Orange-OpenSource/ouds-ios#1031)
- `Elevation` semantic tokens (tokens library v1.7.0) (Orange-OpenSource/ouds-ios#1031)
- `Color semantic` tokens (tokens library v1.7.0) (Orange-OpenSource/ouds-ios#1031)
- `Color raw` tokens (tokens library v1.7.0) (Orange-OpenSource/ouds-ios#1031)
- Orange brand color raw tokens (tokens library v1.7.0) (Orange-OpenSource/ouds-ios#1031)
- `Control item` component tokens (tokens library v1.7.0) (Orange-OpenSource/ouds-ios#1031)
- `Chip` component tokens (tokens library v1.7.0) (Orange-OpenSource/ouds-ios#1031)
- `Button mono` component tokens (tokens library v1.7.0) (Orange-OpenSource/ouds-ios#1031)
- Apply `Shantell Sans` font family for `Wireframe` theme instead of `Chalkboard SE` (Orange-OpenSource/ouds-ios#990)
- Icon for components catalog documentation (Orange-OpenSource/ouds-ios#1019)
- `Color` raw tokens (tokens library v1.6.0) (Orange-OpenSource/ouds-ios#991)
- `Font` semantic tokens (tokens library v1.6.0) (Orange-OpenSource/ouds-ios#991)
- `Checkbox` component tokens for `Sosh` theme (tokens library v1.6.0) (Orange-OpenSource/ouds-ios#991)
- `Dimension`, `size` and `space` semantic tokens names (tokens library v1.6.0) (Orange-OpenSource/ouds-ios#991)
- `Color` semantic tokens for `Orange`, `Orange Inverse`, `Sosh` and `Wireframe` themes (tokens library v1.6.0) (Orange-OpenSource/ouds-ios#991)
- `Color mode` semantic tokens for `Orange`, `Orange Business Tools`, `Sosh` and `Wireframe` themes (tokens library v1.6.0) (Orange-OpenSource/ouds-ios#991)
- `Switch` component tokens for `Orange`, `Orange Business Tools`, `Orange Inverse` and `Sosh themes (tokens library v1.6.0) (Orange-OpenSource/ouds-ios#991)
- `Tag input` component tokens renamed to `input tag` component tokens (tokens library v1.6.0) (Orange-OpenSource/ouds-ios#991)
- `Button` component tokens (tokens library v1.6.0) (Orange-OpenSource/ouds-ios#991)
- Migration to Xcode 26.0 (Orange-OpenSource/ouds-ios#972)
- Improve README for onboarding and newcomers (Orange-OpenSource/ouds-ios#1005)
- Improve web documentation for onboarding and newcomers (Orange-OpenSource/ouds-ios#982)
- Button component `hierarchy` property renamed to `appearance` (Orange-OpenSource/ouds-ios#969)

### Removed

- `Orange Inverse` theme (Orange-OpenSource/ouds-ios#1038)
- All color decorative tokens  (tokens library v1.7.0) (Orange-OpenSource/ouds-ios#1031)

### Fixed

- Button should be disabled if loading state (Orange-OpenSource/ouds-ios#988)

## [0.19.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.18.0...0.19.0) - 2025-09-24

### Added

- Predefined theme tunings for Orange Business and Orange France

### Changed

- Update `SwiftFormat` Swift Package from v0.57.2 to v0.58.0
- Update `ruby/setup-ruby` GitHub Actions action from v1.257.0 to v1.263.0
- Swift package `SwiftLintPlugins` from v0.60.0 to v0.60.1
- Update various GitHub Actions workflows dependencies
- Tuning of themes (like rounded corners) (Orange-OpenSource/ouds-ios#951)

### Fixed

- Button in minimal hierarchy does not handle the hover state (Orange-OpenSource/ouds-ios#942)
- Vocalisation of badge with icons (Orange-OpenSource/ouds-ios#956)
- Badge component does not have bigger sizes if text sizes is increased (Orange-OpenSource#844)

## [0.18.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.17.0...0.18.0) - 2025-09-05

### Added

- Illustrations in documentation (Orange-OpenSource/ouds-ios#666)
- Tag component (Orange-OpenSource/ouds-ios#408)

### Changed

- GitHub Actions `checkout` from v4 to v5
- Swift package `SwiftLintPlugins` from v0.59.1 to v0.60.0
- Migration to Xcode 16.4
- Color semantic tokens (Orange-OpenSource/ouds-ios#915)
- Update API to use a specific size for count and icon badge types (Orange-OpenSource/ouds-ios#855)
- Use specific size types for count and icon badges (Orange-OpenSource/ouds-ios#855)
- Structure of components and files in repository (Orange-OpenSource/ouds-ios#908)
- Update typography of the title in the chip picker component (Orange-OpenSource/ouds-ios#841)
- Chip version 1.3.0 (tokens library v1.5.0) (Orange-OpenSource/ouds-ios#906)
- Text input component tokens (tokens library v1.5.0) (Orange-OpenSource/ouds-ios#898)
- Link component tokens (tokens library v1.5.0) (Orange-OpenSource/ouds-ios#898)
- Button mono component tokens (tokens library v1.5.0) (Orange-OpenSource/ouds-ios#898)
- Button component tokens (tokens library v1.5.0) (Orange-OpenSource/ouds-ios#898)
- Button version 3.0.0 (add brand hierarchy and rounded property, update minimal variant) (Orange-OpenSource/ouds-ios#887)

### Fixed

- Voice Over vocalization for checkbox picker root item if error (Orange-OpenSource/ouds-ios#754)
- Voice Over vocalization for disabled checkbox, radio button and switch (Orange-OpenSource/ouds-ios#715)
- Icon of badge component does not resize if big texts used (Orange-OpenSource/ouds-ios#844)

## [0.17.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.16.0...0.17.0) - 2025-07-24

### Added

- Wireframe theme (Orange-OpenSource/ouds-ios#669)
- Text input component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Text area component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Select input component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Quantity input component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Tag input component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Pin code input component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Color charts for Orange Business Tools theme
- Orange Inverse theme (Orange-OpenSource/ouds-ios#828)
- Orange Business Tools theme (Orange-OpenSource/ouds-ios#821)
- Chip components (Orange-OpenSource/ouds-ios#407)
- Sosh theme (Orange-OpenSource/ouds-ios#665)
- Badge components (Orange-OpenSource/ouds-ios#514)

### Changed

- Color semantic tokens (tokens library v1.4.0) (Orange-OpenSource/ouds-ios#883)
- Border semantic tokens (tokens library v1.4.0) (Orange-OpenSource/ouds-ios#883)
- Text input component tokens (tokens library v1.4.0) (Orange-OpenSource/ouds-ios#883)
- Button component tokens (tokens library v1.4.0) (Orange-OpenSource/ouds-ios#883)
- Control item component (Orange-OpenSource/ouds-ios#875)
- Opacity semantic tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Color repository semantic tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Color mode semantic tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Space semantic tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Tag component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Link component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Chip component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Button component (Orange-OpenSource/ouds-ios#875)
- Button component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Bullet list component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Split color charts semantic tokens to dedicated provider (Orange-OpenSource/ouds-ios#856)
- Swift package `swift-docc-plugin` from v1.4.3 to v1.4.5
- Gem `fastlane` gem from v2.227.2 to v2.228.0
- Swift package `SwifFormat` from v0.56.4 to v0.57.2
- Color mode semantic tokens (tokens library v1.1.0)
- Color multiple semantic tokens (tokens library v1.1.0)

### Removed

- List item component tokens
- Input text component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Select component tokens (tokens library v1.3.0) (Orange-OpenSource/ouds-ios#875)
- Orange theme font family raw tokens

### Fixed

- Update `controlItem` component to use `controlItemBorderRadius*` tokens (Orange-OpenSource/ouds-ios#777)
- Update `switch` component to use `switchBorderRadius*` tokens (Orange-OpenSource/ouds-ios#780)

## [0.16.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.15.0...0.16.0) - 2025-07-07

### Added

- Sosh theme (Orange-OpenSource/ouds-ios#665)
- Versions of components in package
- New content-on color semantic tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- New repository color semantic tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Size semantic tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Dimension semantic tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)

### Changed

- Button component tokens (tokens library v1.2.0)
- Link component tokens (tokens library v1.2.0)
- Checkbox component tokens (tokens library v1.2.0)
- Radio button component tokens (tokens library v1.2.0)
- Button component tokens (tokens library v1.2.0)
- Tag component tokens (tokens library v1.2.0)
- Update `SwiftFormat` Swift Package from v0.56.2 to v0.56.4
- Optional accessibility identifiers for items of radio picker and checkbox picker components
- Switch component tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Checkbox component tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Control item component tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Link component tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Tag component tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Chip component tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Badge component tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Color semantic tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Space semantic tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Border semantic tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Size semantic tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Elevation semantic tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Color raw tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Dimension raw tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)
- Update the names and the order of the divider colors (Orange-OpenSource/ouds-ios#712)  
- In low power mode, stop animations of loading button (Orange-OpenSource/ouds-ios#661)
- Improve documentation of components by adding component versions

### Removed

- Elevation multiple semantic tokens (tokens library v1.1.0) (Orange-OpenSource/ouds-ios#664)

### Fixed

- Divider in component should not increase the size of this component (Orange-OpenSource/ouds-ios#525)
- Background color in pressed and hover states for Radio button and Checkbox components (Orange-OpenSource/ouds-ios#720)  
- Change color of indicator and borders in high contrast mode (light scheme) for radio and checkbox components (Orange-OpenSource/ouds-ios#645)
- Change color of button loader in high contrast light mode (Orange-OpenSource/ouds-ios#437)

## [0.15.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.14.0...0.15.0) - 2025-05-28

### Added

- API and tools to check contrast ratio of colors (#656)

### Changed

- [Tool] Update `SwiftFormat` SwiftPackage pod from v0.56.1 to v0.56.2
- Debug warnings for link and button components for WCAG 2.1 3:1 and 4.5:1 ratios on colored surface (Orange-OpenSource/ouds-ios#656)
- Debug warnings for link and button components for WCAG 2.1 3:1 and 4.5:1 ratios on colored surface (#656)

### Fixed

- Set border as inner stroke (#680)
- Bad wording key for accessibility label of switch item (#642)
- Missing accessibility hint for switch (#642)
- Missing token `colorBorderMuted` (#643)

## [0.14.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.13.0...0.14.0) - 2024-04-29

### Added

- [Library] Checkbox picker component ([#587](https://github.com/Orange-OpenSource/ouds-ios/issues/587))
- [Library] Switch component ([#405](https://github.com/Orange-OpenSource/ouds-ios/issues/405))
- [Tool] New system to generate, build ad upload documentation ([#628](https://github.com/Orange-OpenSource/ouds-ios/issues/628))
- [Library] Add divider component ([#511](https://github.com/Orange-OpenSource/ouds-ios/issues/511))
- [Library] Radio picker component ([#586](https://github.com/Orange-OpenSource/ouds-ios/issues/586))
- [Library] Let control-item-based component flip the icons programatically or not ([#556](https://github.com/Orange-OpenSource/ouds-ios/issues/556))

### Changed

- [Tool] Update `SwiftLint` pod from v0.59.0 to v0.59.1 ([#616](https://github.com/Orange-OpenSource/ouds-ios/pull/616))
- [Tool] Update `json` RubyGem from v2.10.2 to v2.11.3 ([#630](https://github.com/Orange-OpenSource/ouds-ios/pull/630))
- [DemoApp] Update components configuration section ([#637](https://github.com/Orange-OpenSource/ouds-ios/issues/637))
- [DemoApp] Update wording keys ([#623](https://github.com/Orange-OpenSource/ouds-ios/issues/623))
- [DesignToolbox] Udpate component illustrations ([#618](https://github.com/Orange-OpenSource/ouds-ios/issues/618))
- [DesignToolbox] Update configuration section to group content edition in a same group ([#637](https://github.com/Orange-OpenSource/ouds-ios/issues/637))
- [DesignToolbox] Udpate language translations ([#622](https://github.com/Orange-OpenSource/ouds-ios/issues/622))
- [Tool] Fix Gitleaks configuration file and update documentation about version in use
- [Library] Renaming of API ([#608](https://github.com/Orange-OpenSource/ouds-ios/issues/608))
- [DesignToolbox] Order of OCHAcomponents and tokens in design toolbox component page ([#585](https://github.com/Orange-OpenSource/ouds-ios/issues/585))
- [Library] Default hierarchy and style for button component ([#609](https://github.com/Orange-OpenSource/ouds-ios/issues/609))
- [DesignToolbox] Rename checkbox and radio button entries ([#584](https://github.com/Orange-OpenSource/ouds-ios/issues/584))
- [DesignToolbox] Rename the radio buton component ([#583](https://github.com/Orange-OpenSource/ouds-ios/issues/583))
- [Tool] Update `fastlane` gem from v2.227.0 to v2.227.1
- [Tool] Update `SwiftLint` pod from v0.58.2 to v0.59.0

### Removed

- [Library] Partial implementation of inverse theme

### Fixed

- [DesignToolbox] Fixed code samples for disabled cases of components
- [DesignToolbox] Name of layouts for control item components ([#588](https://github.com/Orange-OpenSource/ouds-ios/issues/588))
- [DesignToolbox] Add illustration for link component in RTL mode checkbox and radio button entries ([#555](https://github.com/Orange-OpenSource/ouds-ios/issues/555))

## [0.13.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.12.0...0.13.0) - 2025-04-11

### Added

- [Library] Raw and semantic tokens for color mode ([#599](https://github.com/Orange-OpenSource/ouds-ios/issues/599))
- [DesignToolbox] Add demo screen of the OUDSColoredSurface component ([#521](https://github.com/Orange-OpenSource/ouds-ios/issues/521))
- [Library] Raw and semantic tokens for color mode ([#599](https://github.com/Orange-OpenSource/ouds-ios/issues/599))
- [DesignToolbox] Add demo screen of the OUDSColoredSurface component ([#521](https://github.com/Orange-OpenSource/ouds-ios/issues/521))
- [Library] `Divider` component tokens (tokens library v0.9.0)
- [Library] `dimension1250` raw token of dimension (tokens library v0.9.0)
- [Library] Support of arabic language ([#552](https://github.com/Orange-OpenSource/ouds-ios/issues/552))
- [DesignToolbox] Support of arabic language ([#552](https://github.com/Orange-OpenSource/ouds-ios/issues/552))

### Changed

- [Tool] Migration to Xcode 16.3 ([#580](https://github.com/Orange-OpenSource/ouds-ios/issues/580))
- [Library] Update the OUDSColoredSurface to fix color available ([#521](https://github.com/Orange-OpenSource/ouds-ios/issues/521))
- [Library] Update the OUDSColoredSurface component to fix color available ([#521](https://github.com/Orange-OpenSource/ouds-ios/issues/521))
- [Tool] Migration to Xcode 16.3 ([#580](https://github.com/Orange-OpenSource/ouds-ios/issues/580))
- [Library] Update the OUDSColoredSurface to fix color available ([#521](https://github.com/Orange-OpenSource/ouds-ios/issues/521))
- [Tool] Remove dead code and add `periphery` in CI/CD pipes
- [Library] Tag component token (tokens library v0.11.0)
- [Library] Chip component token (tokens library v0.11.0)
- [Library] Color semantic tokens (tokens library v0.10.0)
- [Library] Control item component tokens (tokens library v0.10.0)
- [Library] New public API to use less color scheme to apply elevation and colors ([#146](https://github.com/Orange-OpenSource/ouds-ios/issues/146)) 
- [Library] `BulletList` component tokens (tokens library v0.9.0)
- [Library] `Chip` component tokens (tokens library v0.9.0)
- [Library] Remove UI test cases on colored surface for radio button and checkbox ([#523](https://github.com/Orange-OpenSource/ouds-ios/issues/523)) 
- [Library] Rafactor the interal interation state used by radio and checkbox components ([#560](https://github.com/Orange-OpenSource/ouds-ios/issues/560)) 
- [Library] Font family, font weight semantic tokens (tokens library v0.8.0) ([#529](https://github.com/Orange-OpenSource/ouds-ios/issues/529))
- [Library] Switch component tokens (tokens library v0.8.0) ([#529](https://github.com/Orange-OpenSource/ouds-ios/issues/529))
- [Library] Color semantic tokens (tokens library v0.8.0) ([#529](https://github.com/Orange-OpenSource/ouds-ios/issues/529))
- [Library] Control item component tokens (tokens library v0.8.0) ([#529](https://github.com/Orange-OpenSource/ouds-ios/issues/529))
- [Tool] Change name of IPA file to upload to store portal

### Removed

- [Library] Chip component token `chipColorBorderEnabled` (tokens library v0.11.0)
- [Library] Color semantic tokens `colorRepositoryOpacityBlackSoft{Light|Dark}` (tokens library v0.10.0)

### Fixed

- [Library] Font composite semantic token `typeLabelDefaultXLarge` ([#590](https://github.com/Orange-OpenSource/ouds-ios/issues/590))
- [Library] Remove extra padding in `ControlItem` ([#572](https://github.com/Orange-OpenSource/ouds-ios/issues/572))
- [Library] Adjust vertical alignment of text labels according to their height in ContolItem ([#550](https://github.com/Orange-OpenSource/ouds-ios/issues/550))
- [Library] Add accessibility label to vocalize the IconOnly button style ([#460](https://github.com/Orange-OpenSource/ouds-ios/issues/460))
- [Library] Chevron for link component pointing to bad direction in RTL mode ([#557](https://github.com/Orange-OpenSource/ouds-ios/issues/557))
- [Library] Remove divider if outline effect is active in RadioItem component ([#564](https://github.com/Orange-OpenSource/ouds-ios/issues/564))
- [DesignToolbox] In RTL mode code sample text not aligned on the left ([#554](https://github.com/Orange-OpenSource/ouds-ios/issues/554))
- [DesignToolbox] Chevron for navigation link pointing to bad direction in RTL mode ([#553](https://github.com/Orange-OpenSource/ouds-ios/issues/553))
- [DesignToolbox] Broken wording in radio button page
- [DesignToolbox] Update Checkbox and Radio button assets on the screen of component list ([#519](https://github.com/Orange-OpenSource/ouds-ios/issues/519))

## [0.12.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.11.0...0.12.0) - 2025-03-20

### Added

- [Library] Radio button component ([#266](https://github.com/Orange-OpenSource/ouds-ios/issues/266))
- [Library] `RadioButton` component tokens (tokens library v0.7.0)
- [Library] Checkbox component ([#264](https://github.com/Orange-OpenSource/ouds-ios/issues/264))
- [Library] `colorDecorativeNeutral*` color semantic tokens (tokens library v0.6.1)

### Changed

- [Tool] Migration to Xcode 16.2 ([#258](https://github.com/Orange-OpenSource/ouds-ios/issues/258))
- [Tool] Update `SwiftLint` pod from v0.58.1 to v0.58.2
- [Tool] Update `fastlane` gem from v2.226.0 to v2.227.0
- [Library] Split checkbox component API for two-values and three-values states ([#497](https://github.com/Orange-OpenSource/ouds-ios/issues/497))
- [Library] Rename *selector* to *indicator* for control item absed components ([#496](https://github.com/Orange-OpenSource/ouds-ios/issues/496))
- [Library] Checkbox component v2 ([#486](https://github.com/Orange-OpenSource/ouds-ios/issues/486))
- [Library] Group components by category in documentation ([#484](https://github.com/Orange-OpenSource/ouds-ios/issues/484))
- [Tool] Update `json` RubyGem from 2.9.0 to 2.10.1
- [Tool] Update `SwiftFormat/CLI` pod from v0.55.3 to v0.55.5
- [Tool] Update `SwiftLint` pod from v0.57.1 to v0.58.1
- [Library] `Color` semantic tokens (tokens library v0.6.1)
- [Library] `Badge`, `Chip` component tokens (tokens library v0.6.1)
- [Library] Initialization of component tokens providers
- [Library] Initialization of themes

### Removed

- [Library] Breadcrumb component tokens

### Fixed

- [DesignToolbox] Checkbox item displaying devider by default and should not ([#502](https://github.com/Orange-OpenSource/ouds-ios/issues/502))
- [Library] Add `spaceRowGap` token between texts in `ControlItem` ([#499](https://github.com/Orange-OpenSource/ouds-ios/issues/499))
- [Library] A11Y improvements for checkbox ([#488](https://github.com/Orange-OpenSource/ouds-ios/issues/488))
- [DesignToolbox] Miscellaneous improvements ([#479](https://github.com/Orange-OpenSource/ouds-ios/issues/479))
- [Library] Fixes for checkbox component ([#477](https://github.com/Orange-OpenSource/ouds-ios/issues/477))
- [Library] Fix radius on button ([#472](https://github.com/Orange-OpenSource/ouds-ios/issues/472))

### Security

- [Tool] Update `json` RubyGem from 2.10.1 to 2.10.2 (CVE-2025-27788) ([#500](https://github.com/Orange-OpenSource/ouds-ios/pull/500))
- [Tool] Update `uri` RubyGem to 1.0.3 (CVE-2025-27221) ([#6](https://github.com/Orange-OpenSource/ouds-ios/security/dependabot/6))

## [0.11.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.10.0...0.11.0) - 2025-02-20

### Added

- [DesignToolbox] French support
- [Library] `ControlItem` component tokens (tokens library v0.6.0)
- [Tool] Upload the IPA of DesignToolbox to the publication store ([#451](https://github.com/Orange-OpenSource/ouds-ios/issues/451))
- [Tool] Add with a script the token library version in documentation and Design Toolbox ([#425](https://github.com/Orange-OpenSource/ouds-ios/issues/425))
- [DesignToolbox] Add text field in component configuration to customize text ([#436](https://github.com/Orange-OpenSource/ouds-ios/issues/436))
- [Library] Link component ([#400](https://github.com/Orange-OpenSource/ouds-ios/issues/400))

### Changed

- [Tool] Move from XCTest to Swift Testing framework ([#340](https://github.com/Orange-OpenSource/ouds-ios/issues/340))
- [Tool] Add SwiftPolyglot in CI/CD to check missing localizables ([#454](https://github.com/Orange-OpenSource/ouds-ios/issues/454))
- [Tool] Move legacy Localizable.strings file to new Apple strings catalogs ([#454](https://github.com/Orange-OpenSource/ouds-ios/issues/454))
- [Tool] Change precision and perception of UI tests to make them pass on Apple Silicon SoC ([#305](https://github.com/Orange-OpenSource/ouds-ios/issues/305))
- [DesignToolbox] Reorganise snapshots files for tests of tokens ([#432](https://github.com/Orange-OpenSource/ouds-ios/issues/432))
- [Library] Apply new naming conventions ([#453](https://github.com/Orange-OpenSource/ouds-ios/issues/453))
- [Library] `Badge`, `Breadcrumb`, `BulletList`, `Button`, `Checkbox`, `InputText`, `Link`, `Skeleton`, `Switch` component tokens (tokens library v0.6.0)

## [0.10.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.9.0...0.10.0) - 2025-01-30

### Added

- [Library] Checkbox and radio button component tokens ([#421](https://github.com/Orange-OpenSource/ouds-ios/issues/421))
- [Library] Badge component tokens (partial implementation) ([#420](https://github.com/Orange-OpenSource/ouds-ios/issues/420))
- [Library] Input text component tokens ([#418](https://github.com/Orange-OpenSource/ouds-ios/issues/418))
- [Library] Bullet list component tokens ([#417](https://github.com/Orange-OpenSource/ouds-ios/issues/417))
- [Library] Breadcrumb component tokens ([#416](https://github.com/Orange-OpenSource/ouds-ios/issues/416))
- [Library] Chip component tokens ([#415](https://github.com/Orange-OpenSource/ouds-ios/issues/415))
- [Library] List item component tokens ([#414](https://github.com/Orange-OpenSource/ouds-ios/issues/414))
- [Library] Switch component tokens ([#412](https://github.com/Orange-OpenSource/ouds-ios/issues/412))
- [Library] Color semantic tokens `colorRepositoryOpacityBlack{High,Soft}*`, `colorRepositoryOpacityWhiteMedium*`, `colorRepositoryPositiveHighDark*` (token library v0.3.0)
- [Library] Button component ([#159](https://github.com/Orange-OpenSource/ouds-ios/issues/159))
- [Library] Apply letter spacing in typography ([#347](https://github.com/Orange-OpenSource/ouds-ios/issues/347))
- [Library] Apply line height in typography ([#348](https://github.com/Orange-OpenSource/ouds-ios/issues/348))
- [Library] Tag component tokens ([#390](https://github.com/Orange-OpenSource/ouds-ios/issues/390))
- [Library] Skeleton component tokens ([#388](https://github.com/Orange-OpenSource/ouds-ios/issues/388))
- [Library] Select component tokens ([#386](https://github.com/Orange-OpenSource/ouds-ios/issues/386))
- [Library] Link component tokens ([#384](https://github.com/Orange-OpenSource/ouds-ios/issues/384))

### Changed

- [Library] Value for color raw token `colorFunctionalScarlet600` (token library v0.4.0)
- [Library] Value for `colorRepositoryOpacityBlackMedium*` (token library v0.3.0)
- [Library] Rename button component token `buttonSizeMaxHeight` to `buttonSizeMaxHeightIconOnly` (token library v0.3.0)
- [Library] Rename color semantic tokens `colorChartFunctionalInformation*` to `colorChartFunctionalInfo*` (token library v0.3.0)
- [DesignToolbox] Rename demo app "Showcase" to "DesignToolbox" ([#85](https://github.com/Orange-OpenSource/ouds-ios/issues/85))
- [DesignToolbox] Update size screen ([#284](https://github.com/Orange-OpenSource/ouds-ios/issues/284))
- [Library] Change stroke style for `BorderModifier`
- [DesignToolbox] Update colors and some refactoring ([#354](https://github.com/Orange-OpenSource/ouds-ios/issues/354))
- [Library] Theme initialization flow ([#393](https://github.com/Orange-OpenSource/ouds-ios/issues/393))

### Fixed

- [DesignToolbox] Add missing illustrations for Button screen ([#403](https://github.com/Orange-OpenSource/ouds-ios/issues/403))

## [0.9.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.8.0...0.9.0) - 2025-01-09

### Added

- [Library] Button component tokens (tokenator *20250109124012*)
- [Library] Size semantic tokens `sizeIconWithLabelMediumSizeXs` and `sizeIconWithLabelSmallSizeXs`
- [Library] Color semantic tokens `colorOpacityLowest*`, `colorOpacityLower*`, `colorChartBorder*` and `colorChartBorderContrast*`

### Changed

- [Library] Rename color semantic tokens `colorContentOnStatusEmphasizedNeutral*` to `colorContentOnStatusEmphasizedAlt*`
- [Library] Rename color semantic tokens `colorOpacityInvisibleBlack*` to `colorOpacityTransparent*`
- [Library] Update color tokens and size tokens (tokenator *20250108083200*, tokens *v24.12.17*, tokens *v24.12.18*)
- [Library] Add details about API versions in documentation ([#374](https://github.com/Orange-OpenSource/ouds-ios/issues/374)) 
- [DesignToolbox] Update show code text ([#361](https://github.com/Orange-OpenSource/ouds-ios/issues/361))

### Removed

- [Library] `colorOpacityInvisibleWhite*`, `colorContentOnActionNegative*` color semantic tokens

## [0.8.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.7.0...0.8.0) - 2024-12-18

### Added

- [Library] New architecture with tokens provider ([#79](https://github.com/Orange-OpenSource/ouds-ios/issues/79))
- [DesignToolbox] Prepare new architecture to add components illustration ([#328](https://github.com/Orange-OpenSource/ouds-ios/issues/328))

### Changed

- [Tool] Update `net-http` gem from 0.5.0 to 0.6.0
- [Tool] Update `SwiftLint` pod from v0.57.0 to v0.57.1
- [Tool] Update `SwiftFormat/CLI` pod from v0.54.6 to v0.55.3
- [Tool] Update `fastlane` gem from v2.225.0 to v2.226.0
- [Library] Update `FontSemanticTokens` (tokenator *20241213075501*)
- [Library] Update `FontSemanticTokens` (tokenator *20241211115813*)
- [Library] Update `FontRawTokens` (tokenator *20241211101443*)
- [Tool] Migrate from `xcode_install` to `xcodes` in Fastfile, freeze Xcode version (16.0)
- [Library] Rename `Typography*` tokens and elements to `Font*` ([#322](https://github.com/Orange-OpenSource/ouds-ios/issues/322))
- [Library] Update `ColorSemanticTokens` (tokenator *20241204111709*)
- [Library] Update `SpaceSemanticTokens` (tokenator *20241204110127*)
- [Library] Rename `opacityTransparent` opacity semantic token to `opacityInvisible`
- [Library] Update `OpacitySemanticTokens` and `OpacityRawTokens` tokens (tokenator *20241204110957*)
- [Library] Update `OrangeBrandColorRawTokens` tokens (tokenator *20241204111119*)
- [Library] Update `SizeSemanticTokens` tokens (tokenator *20241204110236*)
- [Library] Rename any `sizeIcon**` size semantic tokens applying "T-shirt sizes" template
- [Library] Update `ElevationSemanticTokens` and `ColorRawTokens` tokens (tokenator *20241204111249*)
- [Library] Rename any `colorTransparent*` color semantic tokens to `colorOpacity*`
- [DesignToolbox] Reactor UI test to use theme in environment ([#299](https://github.com/Orange-OpenSource/ouds-ios/issues/299))

### Removed

- [Library] Font raw tokens `fontFamilyBrandDefault`, `fontFamilyBrandTV`, `fontFamilySystemArial`, `fontFamilySystemHelvetica`, `fontFamilySystemNotoSans`, `fontFamilySystemSFPro`, `fontFamilySystemRoboto`, `fontFamilyMonospaceMonaco`, `fontFamilyMonospaceCourierNew`, `fontFamilySystemArial`
- [Library] Space semantic tokens `*WithIcon*`, `*WithArrow*` 
- [Library] Elevation semantic tokens `elevationBlurOverlayDefault`, `elevationBlurOverlayEmphasized`, `elevationXOverlayDefault`, `elevationXOverlayEmphasized`, `elevationYOverlayDefault`, `elevationYOverlayEmphasized`, `elevationColorOverlayDefaultLight`, `elevationColorOverlayEmphasizedLight`, `elevationColorOverlayDefaultDark`, `elevationColorOverlayEmphasizedDark`

## [0.7.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.6.0...0.7.0) - 2024-11-29

### Added

- [DesignToolbox] Add code sample for tokens usages in token pages ([#283](https://github.com/Orange-OpenSource/ouds-ios/issues/283))
- [Library] Color some new semantic tokens `colorContentStatus*`,  `colorContentOnBrand*`, `colorContentOnStatus*`, `colorGradient*`, `colorBorder*`, `colorContentOnAction*`
- [Tool] Add UI tests in CI/CD pipelines ([#298](https://github.com/Orange-OpenSource/ouds-ios/issues/298))
- [DesignToolbox] Add more UI tests on demo app ([#154](https://github.com/Orange-OpenSource/ouds-ios/issues/154))

### Changed

- [DesignToolbox] Update space tokens screen ([#275](https://github.com/Orange-OpenSource/ouds-ios/issues/275))
- [Library] Update `BorderRawTokens` and `BorderSemanticTokens` tokens (tokenator *20241204110708*)
- [Library] Update `GridSemanticTokens` tokens (tokenator *20241129080807*)
- [Library] Types `GridExtraCompactSemanticToken`, `GridCompactSemanticToken` and `GridRegularSemanticToken` replaced by `GridSemanticToken` to make tokenator updates integration easier 
- [Library] Update `GridRawTokens` tokens (tokenator *20241128161629*)
- [DesignToolbox] Update color tokens screen 
- [Library] Update `ColorSemanticTokens` tokens (tokenator *20241127112301*)
- [Library] Update `SpaceSemanticTokens` tokens (tokenator *20241127074206*)
- [Library] Update `SizeSemanticTokens` with rename of tokens (tokenator *20241126134156*)
- [Library] Update `ElevationSemanticTokens` (tokenator *20241126120657*)
- [Library] Improve Multiple-based objects for tokenator values integration ([#279](https://github.com/Orange-OpenSource/ouds-ios/issues/279))
- [Tool] Use `macos-15` runner for GitHub Actions builds ([#296](https://github.com/Orange-OpenSource/ouds-ios/issues/296))

### Removed

- [Library] Grid semantic tokens `gridExtraCompactColumnCount`, `gridCompactColumnCount` and `gridRegularColumnCount`
- [Library] Grid raw tokens `gridMargin900`
- [Library] Color semantic tokens `colorContentOnBg*`, `colorBorderOnBg*`, `colorBorderStatus*`, some `colorAction*OnBg*`, `colorDecorative{Primary,Secondary,Tertiary}`, `colorAlwaysOnBg*`, `colorBgBrand{Secondary,Tertiary}`, `colorContentBrand{Secondary,Tertiary}`, `colorBorderBrand{Secondary,Tertiary}`, `colorContentStatusAccent`, ...
- [Library] Some space semantic tokens type aliases to help tokenator job (`SpacePaddingInlineSemanticToken`, `SpacePaddingBlockSemanticToken`, `SpaceGapInlineSemanticToken`, `SpaceGapStackSemanticToken`)
- [Library] All dimension semantic tokens ([#308](https://github.com/Orange-OpenSource/ouds-ios/issues/308))

### Fixed

- [DesignToolbox] Fix VoiceOver issue with element grouping in presentation tokens and update accessibility statement ([#212](https://github.com/Orange-OpenSource/ouds-ios/issues/285))
- [Library] Warning issues for DocC catalogs ([#293](https://github.com/Orange-OpenSource/ouds-ios/issues/293))

## [0.6.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.5.0...0.6.0) - 2024-11-15

### Added

- [DesignToolbox] Update color screen to add a border on color illustration square ([#280](https://github.com/Orange-OpenSource/ouds-ios/issues/280))
- [DesignToolbox] Add grid tokens screen in demo app ([#151](https://github.com/Orange-OpenSource/ouds-ios/issues/151))
- [Tool] GitHub Action to run SwiftLint for *main* and *develop* branches

### Changed

- [Tool] Update `net-http` gem from 0.4.1 to 0.5.0 ([#286](https://github.com/Orange-OpenSource/ouds-ios/issues/286))
- [Tool] Update `cocoapods` gem from 1.15.2 to 1.16.2 ([#286](https://github.com/Orange-OpenSource/ouds-ios/issues/286))
- [Tool] Update `json` gem from 2.7.2 to 2.8.2 ([#286](https://github.com/Orange-OpenSource/ouds-ios/issues/286))
- [Tool] Update `swiftformat/cli` from 0.54.3 to 0.54.6 ([#286](https://github.com/Orange-OpenSource/ouds-ios/issues/286))
- [Tool] Update `Fastlane` from 2.223.1 to 2.225.0 ([#286](https://github.com/Orange-OpenSource/ouds-ios/issues/286))
- [DesignToolbox] Update accessibility statement usage and instructions ([#278](https://github.com/Orange-OpenSource/ouds-ios/issues/278))

### Fixed

- [DesignToolbox] Add missing accessibility label for images ([#212](https://github.com/Orange-OpenSource/ouds-ios/issues/212))
- [DesignToolbox] Fix text sizes when dynamic type is used (a11y) ([#247](https://github.com/Orange-OpenSource/ouds-ios/issues/247))

## [0.5.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.4.1...0.5.0) - 2024-10-31

### Added

- [DesignToolbox] App icons for debug, alpha, beta and production releases ([#140](https://github.com/Orange-OpenSource/ouds-ios/issues/140))
- [Tool] GitHub Actions workflow for CI/CD ([#256](https://github.com/Orange-OpenSource/ouds-ios/issues/256))
- [DesignToolbox] Add new tokens in size tokens page ([#245](https://github.com/Orange-OpenSource/ouds-ios/issues/245))
- [Library] Semantic token `borderWidthFocusInset` (value of `borderWidth100`) ([#207](https://github.com/Orange-OpenSource/ouds-ios/issues/207), [#241](https://github.com/Orange-OpenSource/ouds-ios/issues/241))
- [Library] Semantic token `fontWeightCode` ([#242](https://github.com/Orange-OpenSource/ouds-ios/issues/242))
- [DesignToolbox] Update space tokens screen with all categories ([#178](https://github.com/Orange-OpenSource/ouds-ios/issues/178))

### Changed

- [Library] Update `ElevationSemanticTokens` (tokenator *20241031125053*)
- [Library] Update `OrangeBrandColorRawTokens` (tokenator *20241030132734*)
- [Library] Update `BorderSemanticTokens` (tokenator *20241025110844*)
- [Library] Rename color semantic tokens `colorBackground*` to `colorBg*`
- [Library] Rename `MultipleSpacingTokens` to `MultipleSpaceTokens` and `MultipleSizingTokens` to `MultipleSizeTokens`
- [Library] Extract composite semantic tokens from semantic tokens (`ElevationSemanticTokens`, `TypographySemanticTokens`)
- [Library] Improve documentation about the use of semantic tokens
- [Library] Update `OpacitySemanticTokens` (tokenator *20241025101305*)
- [Library] Rename `*Spacing*Tokens` and `*Sizing*Tokens` to `*Space*Tokens` and `*Size*Tokens` ([#237](https://github.com/Orange-OpenSource/ouds-ios/issues/237))
- [Library] Update `ElevationRawTokens` (tokenator *20241022174330*)
- [Library] Update `DimensionRawTokens` (tokenator *20241022132646*)
- [Tool] Improve configuration of SwiftLint, update to v0.57.0 ([#77](https://github.com/Orange-OpenSource/ouds-ios/pull/77))
- [Library] Rename all color semantic tokens `*OnBackground*` to `*OnBg*` ([#208](https://github.com/Orange-OpenSource/ouds-ios/issues/208))
- [Library] Rename `colorDecorativeBrandTertiary` to `colorDecorativeTertiary`
- [Library] Rename `colorDecorativeBrandPrimary` to `colorDecorativePrimary` ([#208](https://github.com/Orange-OpenSource/ouds-ios/issues/208))
- [Library] Rename `colorDecorativeSkinTint*` to `colorDecorativeSkinTint*`
- [Library] Rename `colorActionVisitedOnBackgroundEmphasized` to `colorActionVisitedOnBgEmphasized` ([#208](https://github.com/Orange-OpenSource/ouds-ios/issues/208))
- [Library] Update color semantic tokens ([#208](https://github.com/Orange-OpenSource/ouds-ios/issues/208))
- [Library] Update `BorderRawTokens` (tokenator *20241022102003*)
- [Library] Update `ColorRawTokens` (tokenator *20241021180411*)
- [Tool] Migration to Swift 6
- [Tool] Migration from *Xcode 15.3* to to *Xcode 16* ([#201](https://github.com/Orange-OpenSource/ouds-ios/issues/201))
- [Library] Rename `borderWidthOutsideFocus` to `borderWidthFocus` ([#207](https://github.com/Orange-OpenSource/ouds-ios/issues/207))
- [Library] Update `OpacityRawTokens` (tokenator *20241021134644*)

### Removed

- [Library] Semantic tokens `colorDecorativeBrandTertiaryMuted`, `colorDecorativeBrandTertiaryEmphasized` ([#208](https://github.com/Orange-OpenSource/ouds-ios/issues/208))
- [Library] Semantic tokens `colorDecorativeBrandSecondaryMuted`, `colorDecorativeBrandSecondaryEmphasized` ([#208](https://github.com/Orange-OpenSource/ouds-ios/issues/208))
- [Library] Semantic tokens `colorDecorativeBrandPrimaryMuted`, `colorDecorativeBrandPrimaryEmphasized` ([#208](https://github.com/Orange-OpenSource/ouds-ios/issues/208))
- [Library] Semantic tokens `elevationBlurFocus`, `elevationXFocus`, `elevationYFocus`, `elevationColorFocus` ([#209](https://github.com/Orange-OpenSource/ouds-ios/issues/209))

### Fixed

- [DesignToolbox] Update typography screen to use right color on token name ([#213](https://github.com/Orange-OpenSource/ouds-ios/issues/213))
- [DesignToolbox] Remove duplicated section in color page for content on background values ([#236](https://github.com/Orange-OpenSource/ouds-ios/issues/236))
- [DesignToolbox] Hide from Voice Over decorative image in theme selector (a11y)

### Security

- [Tool] Move to Ruby 3.3.5 to fix Dependabot alert about *REXML ReDoS vulnerability* (CVE-2024-49761) ([#5](https://github.com/Orange-OpenSource/ouds-ios/security/dependabot/5))

## [0.4.1](https://github.com/Orange-OpenSource/ouds-ios/compare/0.4.0...0.4.1) - 2024-10-21

### Fixed

- [DesignToolbox] App crash on color token page opening ([#215](https://github.com/Orange-OpenSource/ouds-ios/issues/215))

## [0.4.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.3.0...0.4.0) - 2024-10-18

### Added

- [DesignToolbox] Update opacity screen with new design ([#200](https://github.com/Orange-OpenSource/ouds-ios/issues/200))
- [DesignToolbox] Add color tokens screen in demo app ([#152](https://github.com/Orange-OpenSource/ouds-ios/issues/152))
- [Library] Add semantic tokens `spacePaddingInlineTallest`, `spacePaddingBlockTallest`, `spaceColumnGapTaller`, `spaceColumnGapWithArrowShortest`, `spaceRowGapShortest` (Figjam final synchronization of October 16th)
- [Library] Add semantic color tokens ([#124](https://github.com/Orange-OpenSource/ouds-ios/issues/124))
- [DesignToolbox] Fix some design issues and mutualize some UI elements ([#189](https://github.com/Orange-OpenSource/ouds-ios/issues/189))
- [DesignToolbox] Add sizing tokens screen in demo app ([#150](https://github.com/Orange-OpenSource/ouds-ios/issues/150))
- [DesignToolbox] Add spacing tokens screen in demo app ([#149](https://github.com/Orange-OpenSource/ouds-ios/issues/149))
- [Library] Add color semantic tokens `colorContentTransparentDefault`, `colorBorderTransparentDefault` and `colorBackgroundTransparentDefault` (October 8th) ([#177](https://github.com/Orange-OpenSource/ouds-ios/issues/177))
- [DesignToolbox] On opacity screen, add a border around the view showing the opacity ([#157](https://github.com/Orange-OpenSource/ouds-ios/issues/157))

### Changed

- [Library] Update of semantic typography tokens (Figjam final synchronization of October 16th)
- [Library] Update of semantic grid tokens `gridExtraCompactColumnCount`, `gridCompactColumnGap`, `gridRegularColumnGap` (Figjam final synchronization of October 16th)
- [Library] Update of semantic elevation token `elevationStickyNavigationScrolled` (Figjam final synchronization of October 16th)
- [Library] Update of semantic color tokens, semantic sizing tokens (Figjam final synchronization of October 16th)
- [Library/DesignToolbox] Updates SwiftLint rules, fix linter warnings ([#143](https://github.com/Orange-OpenSource/ouds-ios/issues/143))
- [Tool] Update the templates for GitHub issues
- [Tool] Improve script for documentation generation ([#168](https://github.com/Orange-OpenSource/ouds-ios/issues/168))
- [Library] Rename raw brand-specific color tokens in Orange theme (no use of "brand" word) ([#179](https://github.com/Orange-OpenSource/ouds-ios/issues/179))
- [Library] `fontLetterSpacingMobile*` and `fontLetterSpacingTablet*` merged in `MultipleFontLetterSpacingTokens` objects
- [Library] `fontLineHeightMobile*` and `fontLineHeightTablet*` merged in `MultipleFontLineHeightTokens` objects
- [Library] `fontSizeMobile*` and `fontSizeTablet*` merged in `MultipleFontSizeTokens` objects 
- [Library] Update semantic and raw tokens for fonts ([#155](https://github.com/Orange-OpenSource/ouds-ios/issues/155))
- [Library] Update semantic tokens for fonts (October 7th) ([#172](https://github.com/Orange-OpenSource/ouds-ios/issues/172))
- [Library] Update raw tokens for fonts (October 7th) ([#170](https://github.com/Orange-OpenSource/ouds-ios/issues/170))
- [Library] Any semantic token of sizing `TypeXXX` has been replaced by `TypeSizeXXX` (update of October 7th)
- [Library] Any semantic tokens of sizing `WithTypeXXX` has been replaced by `TypzeXXX` (update of October 7th)
- [Library] Update semantic tokens for sizing (October 7th) ([#173](https://github.com/Orange-OpenSource/ouds-ios/issues/173))
- [Library] Any semantic tokens of spacing `isIcon` and `isArrow` are now `withIcon` and `withArrow` (update of October 7th)
- [Library] Update semantic tokens for spacing (October 4th) ([#174](https://github.com/Orange-OpenSource/ouds-ios/issues/174))
- [Library] Update semantic tokens for spacing (October 4th) ([#156](https://github.com/Orange-OpenSource/ouds-ios/issues/156))
- [Library] Update raw tokens for dimensions (October 7th) ([#169](https://github.com/Orange-OpenSource/ouds-ios/issues/169))

### Removed

- [Library] Raw typography token `fontSize100` (Figjam final synchronization of October 16th)
- [Library] Semantic token `spaceColumnGapWithArrowTaller` (Figjam final synchronization of October 16th)
- [Library] Remove all color alias semantic tokens and any optional color tokens type uses
- [Library] `SoshTheme` ([#180](https://github.com/Orange-OpenSource/ouds-ios/issues/180))
- [Library] `fontSizeMobile*`, `fontSizeTablet*`, `fontLineHeightMobile*`, `fontLineHeightTablet*`, `fontLetterSpacingMobile*`, `fontLetterSpacingTablet*` removed (update of October 4th)
- [Library] `spaceRowGapWithIconTaller`, `spaceColumnGapWithIconTaller` removed (update of October 7th)

### Fixed

- [Library] `typeBodyDefaultLarge` font weight ([#191](https://github.com/Orange-OpenSource/ouds-ios/issues/191))

## [0.3.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.2.0...0.3.0) - 2024-10-04

### Added

- [Library] Add color semantic tokens `colorBackgroundStatusNeutral`, some `OnBackgroundEmphasized`, `colorBackgroundAction`, `colorBackgroundAlways`, `colorContent` variants
- [Library] Add typography semantic tokens for font letter spacing
- [DesignToolbox] Create token section (Border, Typography, Elevation, Opacity) ([#120](https://github.com/Orange-OpenSource/ouds-ios/issues/120))
- [Library] Unit tests for multiple tokens
- [Library] Add color semantic composite tokens embeding light and dark modes values
- [Library] Add spacing semantic tokens "huge" and "jumbo"
- [Library] Add closed "sys" dimension semantic tokens
- [Tool] GitHub issue template for tokens update request
- [Library] Add more sizing semantic tokens ([#122](https://github.com/Orange-OpenSource/ouds-ios/issues/122))
- [Library] Add letter spacing and more font family tokens for typography ([#51](https://github.com/Orange-OpenSource/ouds-ios/issues/51))

### Changed

- [Library] Rename and move color raw tokens for core, Orange brand and Sosh brand
- [Library] Remove web-specific grid tokens, keep compact/regular widths ([#147](https://github.com/Orange-OpenSource/ouds-ios/pull/147))
- [Library] Rename of typography font weight raw tokens
- [Library] Rename dimension semantic tokens to apply T-Shirt size rules ([#130](https://github.com/Orange-OpenSource/ouds-ios/issues/130))
- [Library] Rename `SizingCompositeSemanticToken` to `MultipleSizingSemanticToken` to keep "composite" word for *Figma* design system
- [Library] Rename `ColorCompositeSemanticToken` to `MultipleColorRawToken` to keep "composite" word for *Figma* design system
- [Library] Rename `TypographyCompositeSemanticToken` to `MultipleTypographyTokens` to keep "composite" word for *Figma* design system
- [Library] Rename `SpacingCompositeSemanticToken` to `MultipleSpacingTokens` to keep "composite" word for *Figma* design system
- [Library] Rename `SizingCompositeSemanticToken` to `MultipleSizingTokens` to keep "composite" word for *Figma* design system
- [Library] Rename `ColorCompositeSemanticToken` to `MultipleColorTokens` to keep "composite" word for *Figma* design system
- [Library] Elevation colors have been merged into "multiple" objects colors to have less variables and manage color schemes
- [Library] Rename `ColorCompositeSemanticToken` to `MultipleColorSemanticToken` to keep "composite" word for *Figma* design system
- [Library] Elevation colors have been merged into composite colors to have less variables and manage color schemes
- [Library] Rename `SpacingCompositeSemanticToken` to `MultipleSpacingTokens` to keep "composite" word for *Figma* design system
- [Library] Rename `SizingCompositeSemanticToken` to `MultipleSizingTokens` to keep "composite" word for *Figma* design system
- [Library] Rename `ColorCompositeSemanticToken` to `MultipleColorTokens` to keep "composite" word for *Figma* design system
- [Library] Elevation colors have been merged into "multiple" objects colors to have less variables and manage color schemes
- [Library] Update color semantic tokens to better manage light and dark modes values
- [Library] Update elevation colors focus light and dark
- [Library] Rename space padding inline component tokens by removing "component" word
- [Library] Improve documentation about raw and semantic tokens definitions ([#127](https://github.com/Orange-OpenSource/ouds-ios/issues/127))
- [Library] Improve documentation about raw tokens definitions
- [Library] Move composite tokens elsewhere to help parser ([#129](https://github.com/Orange-OpenSource/ouds-ios/issues/129))
- [Library] Improve documentation about raw and semantic tokens definitions ([#127](https://github.com/Orange-OpenSource/ouds-ios/issues/127))
- [Library] Rename some sizing semantic tokens ([#122](https://github.com/Orange-OpenSource/ouds-ios/issues/122))
- [Library] Replace "adaptable" word by "scaled" in space semantic tokens, "fix" by "fixed" and remove "layout" ([#117](https://github.com/Orange-OpenSource/ouds-ios/issues/117))

### Removed

- [Library] Color semantic token `colorBackgroundEmphasizedSecondary`, `colorOnBackground` variants
- [Library] Remove raw tokens `elevationZIndex` ([#119](https://github.com/Orange-OpenSource/ouds-ios/issues/119))

### Fixed

- [Library] Blur values for elevation composite raw tokens

## [0.2.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.1.0...0.2.0) - 2024-09-19

### Added

- [Tests] Add UI regression tests using snapshot comparisons with *swift-snapshot-testing* tool ([#78](https://github.com/Orange-OpenSource/ouds-ios/issues/78))
- [DesignToolbox] Display fake components for elevation rendering tests
- [Library] A theme can now override the custom font family
- [Tests] Add more unit tests for theme overriding and raw tokens controls
- [Library] Add and update raw and semantic grid tokens ([#40](https://github.com/Orange-OpenSource/ouds-ios/issues/40))
- [Library] Manage regular and compact layouts for sizing and spacing tokens
- [Library] "Box shadow 0" has been defined and "elevation drag" changed
- [Doc] Create the basics of a documentation ([#9](https://github.com/Orange-OpenSource/ouds-ios/issues/9))
- [Library] Add more semanttic and raw tokens for typography
- [Library] Add more semantic and raw tokens for typography, and SwiftUI API to apply them
- [Library] Computation of SwiftUI radius from Figma blur and spread values for elevation tokens
- [Library] Add elevation tokens ([#32](https://github.com/Orange-OpenSource/ouds-ios/issues/32))

### Changed

- [Library] Split raws, semantics and components tokens definitions and also values, composites and type aliases
- [DesignToolbox] Improve Fastlane alpha build notifications
- [Library] Do not store blur value in elevation semantic tokens
- [Library] Change type aliases for X and Y offsets of elevations tokens
- [Library] Update border semantic tokens values ([#106](https://github.com/Orange-OpenSource/ouds-ios/issues/106))
- [DesignToolbox] Add fake components for demo and tokens tests
- [Library] Remove spread value for elevation tokens
- [Library] Remove paragraph spacing tokens for typography
- [Library] Term "fluid" has been replaced by "adaptable" in spacing semantic tokens
- [Doc] Improve DocC documentation about tokens and views extensions
- [Doc] Add more details in release documentation
- [Library] Rename semantic token "opacityEmphasized" to "opacityStrong" ([#94](https://github.com/Orange-OpenSource/ouds-ios/issues/94))
- [Library] Update value of opacity raw token "opacity800" from 0.88 to 0.80 ([#87](https://github.com/Orange-OpenSource/ouds-ios/issues/87))
- [Tests] Add missing unit tests for opacity raw tokens
- [Library] "OUDSThemesCommons" product has been renamed to "OUDS"

### Removed

- [Library] Remove Z Index tokens for elevations ([#109](https://github.com/Orange-OpenSource/ouds-ios/issues/109))
- [Library] Remove token "borderRadiusPill" and "borderRadiusCircle" ([#58](https://github.com/Orange-OpenSource/ouds-ios/issues/58))
- [Library] "Emphasis" words have been replaced by "emphasized"
- [Library] "Box shadow" words have been removed in elevation semantic and raw tokens 

### Fixed

- [Library] Fix some typos in documentation ([#89](https://github.com/Orange-OpenSource/ouds-ios/issues/89))

## [0.1.0](https://github.com/Orange-OpenSource/ouds-ios/compare/0.0.0...0.1.0) - 2024-08-08

### Added

- [Library] Add simple logger for console outputs
- [Tests] Add unit tests for Sosh brand colors raw tokens
- [Tests] Add unit tests for Orange brand colors raw tokens
- [Tests] Add unit tests for foundations
- [Tests] Add unit tests for raw tokens and semantic tokens for colors
- [Library] Add draft of raw tokens and semantic tokens for grids

### Changed

- [Library] Redefine Swift Package with clearer path for sources, tests cases and test plan
- [Library] Expose product "OUDSThemesCommons" instead of "OUDSThemesShared"
- [Tests] Improve unit tests for elevation semantic tokens
- [Tests] Improve unit tests for typography raw tokens
- [Tests] Improve unit tests for opacity raw tokens
- [Tests] Improve unit tests for elevations raw tokens
- [Tests] Improve unit tests for dimensions raw tokens
- [Tests] Improve unit tests for borders raw tokens

### Fixed

- [Library] Value for color raw token colorFunctionalScarlet700

## [0.0.0](https://github.com/Orange-OpenSource/ouds-ios/tree/main) - 2024-08-07

### Added

- [Library] Add draft of raw tokens and semantic tokens for typography
- [Library] Add draft of raw tokens and semantic tokens for dimensions
- [Library] Add draft of raw tokens and semantic tokens for colors
- [Library] Add draft of raw tokens and semantic tokens for grids
- [Library] Add draft of raw tokens and semantic tokens for elevation
- [Library] Add raw tokens and semantic tokens for opacity ([#29](https://github.com/Orange-OpenSource/ouds-ios/issues/29))
- [Library] Add raw tokens and semantic tokens for border ([#30](https://github.com/Orange-OpenSource/ouds-ios/issues/30))
- [Library] Define Swift Package architecture of library and tokens (raw and semantic) ([#33](https://github.com/Orange-OpenSource/ouds-ios/issues/33))
- [Library] Define Swift Package library for OUDS ([#46](https://github.com/Orange-OpenSource/ouds-ios/issues/46))
- [DesignToolbox] Publication of comment on issues about new alpha build upload on TestFlight ([#56](https://github.com/Orange-OpenSource/ouds-ios/issues/56))
- [DesignToolbox] Distribute demo app development version ([#12](https://github.com/Orange-OpenSource/ouds-ios/issues/12)) 
- [DesignToolbox] Distribute demo app for feature validation ([#13](https://github.com/Orange-OpenSource/ouds-ios/issues/13))
- [DesignToolbox] Create the basic architecture of the demo application ([#6](https://github.com/Orange-OpenSource/ouds-ios/issues/6))
