---
name: ouds-ios-guide-migration
description: Use when the user wants to migrate OUDS iOS code from an older version (1.0.0 or later) to another, or when deprecated or removed OUDS APIs are detected in the codebase
license: MIT
---

# Skill: ouds-ios-guide-migration

Covers breaking changes and deprecated symbols.
For full before/after examples, refer to `MIGRATION.md` in the project root.

---

## Quick-reference: what changed, when

| From → To | Impact | Key changes |
|---|---|---|
| v1.0.0 → v1.1.0 | High | `Multiple*Tokens` → `Multiple*Token`; button border tokens shortened |
| v1.1.0 → v1.2.0 | High | Theme renamed: `OrangeBusinessTools` → `OrangeCompact` |
| v1.2.0 → v1.3.0 | Low | `oudsVerticalSizeClass` removed; `UnorderedIcon` → `UnorderedAsset` |
| v1.3.0 → v1.4.0 | Low | `ouds`-prefixed `View` methods removed; `OUDSTabBar(selected:)` → `(selectedTab:)` |
| v1.4.0 → v2.0.0 | High | Token renames (colors, elevations, sizes, badge, bar); charts provider renamed; toolbar action type enriched |
| v2.0.0 → v2.1.0 | Low | Component token `spacePaddingBlockDensityCompactTopAlignmentTopText_container` renamed |
| v2.0.0 → v2.2.0 | Medium | `OUDSBadge` split into `OUDSBadgeStandard`, `OUDSBadgeCount`, `OUDSBadgeIcon` |
| v2.2.0 → v2.3.0 | Low | `OUDSIcon` → `OUDSImage`; all `icon: Image` + `flipIcon` + `renderingMode` params replaced by `OUDSImage` |
| v2.3.0 → v3.0.0 | High | Button/tag/link component token renames (add `Default` suffix); `icon.colorContentDefault` removed; `theme.controlItem` → `theme.listItem`; `OUDSLink.Indicator.back` → `.previous`; `OUDSChipPickerData.Layout.icon(icon:…)` → `.image(image:)`; `.textAndIcon` → `.textAndImage`; alert status `.neutral(icon:)`/`.accent(icon:)` → `(image:)`; `OUDSBadgeIcon` status `.neutral(icon:flipped:renderingMode:)`/`.accent(…)` → `(image: OUDSImage)`; `forceOUDSLegacyTabBar` → `forceOUDSLegacyLayout`; `OUDSLegacyTabBarModifier` → `OUDSLegacyLayoutModifier`; `OUDSButton.Style.loading` → `.loading()`; `OUDSTag` `hasLoader:` removed → use `loadingLabel:`/`loadingKey:` inits, now with optional `progress:` |
| v3.0.0 → v3.2.0 | Low | `OUDSListItemData` — all 6 String/`AttributedString` initializers deprecated; new unified initializers `init(label: Label, …)` / `init(label: some View, accessibilityLabel:, …)` taking `OUDSListItemData.Label` + `OUDSTextualContent` (`.raw` / `.localized` / `.rich`) for `description` / `overline` / `extraLabel` / `helperText`. `OUDSTextualContent` becomes `public @frozen`; both it and `Label` conform to `ExpressibleByStringLiteral`. `Label.text` deprecated in favor of new `Label.textual(OUDSTextualContent, isBold:)`. `OUDSBulletList.Item` — `String` / `AttributedString` / `LocalizedStringKey` initializers deprecated; new `init(_: OUDSTextualContent, …)`. `OUDSTextArea` — `HelperText.plain` / `.rich` deprecated in favor of `.textual(OUDSTextualContent)`; `Status.error(message:)` / `.richError(message:)` deprecated in favor of `.textualError(message: OUDSTextualContent)`. `OUDSPasswordInput` — 4 initializers (`helperText` `String?` / `AttributedString`) deprecated; 2 new initializers taking `helperText: OUDSTextualContent?`. `OUDSTextInput` — 4 initializers (`helperText` `String?` / `AttributedString`) deprecated; 2 new initializers taking `helperText: OUDSTextualContent?`; `Status.error(message:)` / `.richError(message:)` deprecated in favor of `.textualError(message:)` (also used by `OUDSPasswordInput`). `OUDSPinCodeInput` — 3 initializers (`helperText` `String?` / `AttributedString` / `helperText key: LocalizedStringKey`) deprecated; 1 new initializer taking `helperText: OUDSTextualContent?`; `Status.error(message:)` / `.richError(message:)` deprecated in favor of `.textualError(message: OUDSTextualContent)`. `OUDSCheckboxItemIndeterminate` — 2 initializers (`errorText: String?`) deprecated; 2 new initializers taking `errorText: OUDSTextualContent?`. `OUDSSwitchItem`, `OUDSCheckboxItem` and `OUDSRadioItem` — 4 initializers each (`errorText` `String?` / `AttributedString`) deprecated; 2 new initializers each taking `errorText: OUDSTextualContent?`. `OUDSAlertMessage` — 8 initializers (`String` / `AttributedString` `description`, `[String]` / `[AttributedString]` `bulletList`) deprecated; 2 new initializers (`label:` / `_ key:`) taking `description: OUDSTextualContent?` and `bulletList: [OUDSTextualContent]`. |
| v3.2.0 → v3.3.0 | Medium | Semantic colors: `contentStatusInverse*` and `opacityTransparentInverse*` removed (internal to Figma); non-inverse `opacityTransparent*` unchanged; `overlayFloating*` → `overlaySticky*` with deprecated aliases. List item `colorBgBadgeSafetyArea` → `colorBadgeSafetyArea`. PIN code input `sizeMinWidth` → `sizeMinWidthDigitInput`, `sizeMaxWidth` → `sizeMaxWidthDigitInput` (deprecated aliases retained; update custom overrides). Text input `spacePaddingBlockTopHelperText` → `spacePaddingBlockHelperText`, `spacePaddingInlineTrailingAction` → `spacePaddingInlineLeadingTrailingAction` (old names deprecated in the protocol). Icon `colorContentStatusWarningInverseInternalShape` and `colorContentStatusWarningInverseExternalShape` removed; no automatic replacement. Raw font `FontRawTokens.familyMonospaceMonaco` removed, not deprecated; no automatic replacement. `OUDSNavigationLink` — `init(title:…)` and `init(_ key: LocalizedStringKey, …)` deprecated; new `init(data: OUDSListItemData, indicatorType:leading:trailing:style:destination:)` with the same content options as `OUDSNavigationListItem`. |
| v3.3.0 → v4.0.0 | High | Removed v3.3 aliases: list item `colorBgBadgeSafetyArea`, PIN code input `sizeMinWidth` / `sizeMaxWidth`, and semantic colors `overlayFloating*`. Semantic colors `overlayModalSheet*` and `overlaySticky*` deprecated without replacement. Switch cursor width and height tokens removed and replaced by `sizeCursorSelected` / `sizeCursorUnselected`. Overlay color modes `onOverlayModal` / `Light` / `Dark` renamed to `onOverlaySurface` / `Light` / `Dark`. `Tuning` property and initializer label renames: `hasRoundedTextInputs` → `hasRoundedInputs`, `hasRoundedAlertMessages` → `hasRoundedAlerts`, `hasRoundedListItems` → `hasRoundedCardItems`; old names removed and initializer arguments reordered. New `hasRoundedChatInputs` and `hasRoundedModals`. Predefined tunings changed: `OrangeFrance` rounds chat input (≠ `default`), `OrangeBusiness`/`Sosh`/`Wireframe` = `allRounded`. `OrangeTheme`/`OrangeCompactTheme` default tuning is now `Tuning.OrangeFrance`. |

---

## Migration workflow

1. **Detect** — grep for deprecated symbols (commands below).
2. **Transform** — apply the rules for the relevant version.
3. **Build** — `swift build` must succeed with zero errors.
4. **Check warnings** — `swift build 2>&1 | grep -i deprecated` must return nothing OUDS-related.
5. **Test** — `swift test` must pass.

---

## Detection grep commands

```bash
# List item alias (renamed in v3.3.0, removed in v4.0.0) and icon token removals (v3.3.0).
# Search consuming application sources, not the OUDS library's deprecated alias declarations.
grep -rnE \
  'colorBgBadgeSafetyArea|colorContentStatusWarningInverseInternalShape|colorContentStatusWarningInverseExternalShape' \
  --include="*.swift" .

# PIN code input width renames (v3.3.0; aliases removed in v4.0.0).
# Exclude the new names and other components.
grep -rnE \
  'pinCodeInput[.]size(Min|Max)Width([^[:alnum:]_]|$)' \
  --include="*.swift" .
# Also review custom PIN code token providers for declarations/overrides of the old names.

# Text input spacing renames (v3.3.0) — exclude similarly named tokens of other components.
grep -rnE \
  'textInput[.](spacePaddingBlockTopHelperText|spacePaddingInlineTrailingAction)([^[:alnum:]_]|$)' \
  --include="*.swift" .
# Also review custom text input token providers for declarations/overrides of the old names.

# Semantic color removals and overlay renames (v3.3.0).
# This deliberately excludes opacityTransparent / opacityTransparentLight / opacityTransparentDark.
grep -rnE \
  'contentStatusInverse|opacityTransparentInverse|overlayFloating' \
  --include="*.swift" .

# Removed raw font token (v3.3.0).
grep -rnF 'familyMonospaceMonaco' --include="*.swift" .

# Deprecated OUDSNavigationLink initializers (v3.3.0) — title: or LocalizedStringKey as first argument.
grep -rnE 'OUDSNavigationLink[(](title:|"|_ )' --include="*.swift" .

# Removed switch cursor size tokens (v4.0.0) — exclude the pressed-state widths.
grep -rnE 'size(Width|Height)Cursor(Unselected|Selected)([^[:alnum:]_]|$)' \
  --include="*.swift" .

# Renamed overlay color mode tokens (v4.0.0), including custom provider declarations.
grep -rnE '(^|[^[:alnum:]_])onOverlayModal(Light|Dark)?([^[:alnum:]_]|$)' \
  --include="*.swift" .

# Removed or deprecated semantic overlay color tokens (v4.0.0).
grep -rnE '(^|[^[:alnum:]_])overlay(Floating|ModalSheet|Sticky)(Light|Dark)?([^[:alnum:]_]|$)' \
  --include="*.swift" .

# Removed Tuning names (v4.0.0) — property access and initializer argument labels.
grep -rnE '(^|[^[:alnum:]_])hasRounded(TextInputs|AlertMessages|ListItems)([^[:alnum:]_]|$)' \
  --include="*.swift" .

# Typography defaults (v4.0.0) — review matches for omitted hasMarker: or size: arguments.
grep -rnE 'OUDS(Heading|Label|Body)[[:space:]]*\(' --include="*.swift" .

# Tag appearance default (v4.0.0) — review non-loading tags that omit appearance:.
grep -rnE 'OUDSTag[[:space:]]*\(' --include="*.swift" .

# PIN code input length default (v4.0.0) — review calls that omit length:.
grep -rnE 'OUDSPinCodeInput[[:space:]]*\(' --include="*.swift" .

# Standard and icon badge size defaults (v4.0.0) — review calls that omit size:.
grep -rnE 'OUDSBadge(Standard|Icon)[[:space:]]*\(' --include="*.swift" .

# Alert message status default (v4.0.0) — review calls that omit status:.
grep -rnE 'OUDSAlertMessage[[:space:]]*\(' --include="*.swift" .

# Skeleton vertical padding default (v4.0.0) — review initializer calls that omit securityMargin:.
grep -rnE 'OUDSSkeleton[[:space:]]*\(' --include="*.swift" .

# Bullet list branding default (v4.0.0) — review omitted type: and .unordered defaults,
# including nested subListType: overrides.
grep -rnE 'OUDSBulletList[[:space:]]*[(\{]|[.]unordered' --include="*.swift" .

# Breaking changes (v3.0.0)
grep -rn \
  "theme\.controlItem\|icon\.colorContentDefault\|spaceInsetLoader\|\.sizeMaxHeightIconOnly\b\|\.sizeMinHeight\b\|\.sizeMinWidth\b\|\.sizeIcon\b\|\.sizeIconOnly\b\|\.sizeProgressIndicator\b\|\.spaceColumnGapIconChevron\b\|\.spaceColumnGapChevron\b\|\.spaceInsetIconOnly\b\|\.spacePaddingBlock\b\|\.spacePaddingInlineChevronEnd\b\|\.spacePaddingInlineChevronStart\b\|\.spacePaddingInlineEndIconStart\b\|\.spacePaddingInlineIconNone\b\|\.spacePaddingInlineStartIconEnd\b\|indicator: \.back\b\|forceOUDSLegacyTabBar\|OUDSLegacyTabBarModifier\|hasLoader:" \
  --include="*.swift" .

# Active deprecations (v2.x)
grep -rn \
  "OUDSBadge\b\|OUDSIcon\b\|icon: Image\|flipIcon\|renderingMode:\|spacePaddingBlockDensityCompactTopAlignmentTopText_container" \
  --include="*.swift" .

# Removed symbols (v1.x era)
grep -rn \
  "oudsVerticalSizeClass\|UnorderedIcon\|\.free(\|OUDSTabBar(selected:\|\.ouds[A-Z]\|Multiple.*Tokens\b\|OrangeBusinessTools\|buttonBorderRadius\|buttonBorderWidth" \
  --include="*.swift" .
```

---

## v1.0.0 → v1.1.0

| Old | New |
|---|---|
| `MultipleElevationCompositeRawTokens` | `MultipleElevationCompositeRawToken` |
| `MultipleColorSemanticTokens` | `MultipleColorSemanticToken` |
| `MultipleFontCompositeSemanticTokens` | `MultipleFontCompositeSemanticToken` |
| `MultipleFontLetterSpacingSemanticTokens` | `MultipleFontLetterSpacingSemanticToken` |
| `MultipleFontLineHeightSemanticTokens` | `MultipleFontLineHeightSemanticToken` |
| `MultipleFontSizeSemanticTokens` | `MultipleFontSizeSemanticToken` |
| `MultipleSizeSemanticTokens` | `MultipleSizeSemanticToken` |
| `MultipleSpaceSemanticTokens` | `MultipleSpaceSemanticToken` |
| `theme.button.buttonBorderRadiusDefault` | `theme.button.borderRadiusDefault` |
| `theme.button.buttonBorderRadiusRounded` | `theme.button.borderRadiusRounded` |
| `theme.button.buttonBorderRadiusSocial` | `theme.button.borderRadiusSocial` |
| `theme.button.buttonBorderWidthDefault` | `theme.button.borderWidthDefault` |
| `theme.button.buttonBorderWidthDefaultInteraction` | `theme.button.borderWidthDefaultInteraction` |
| `theme.button.buttonBorderWidthDefaultInteractionMono` | `theme.button.borderWidthDefaultInteractionMono` |

---

## v1.1.0 → v1.2.0

Replace everywhere: `OUDSThemeOrangeBusinessTools` → `OUDSThemeOrangeCompact`, `OrangeBusinessToolsTheme` → `OrangeCompactTheme`, `OrangeBusinessTools` → `OrangeCompact`.

---

## v1.2.0 → v1.3.0

- Remove all uses of `@Environment(\.oudsVerticalSizeClass)`.
- Rename `OUDSBulletList.UnorderedIcon` → `OUDSBulletList.UnorderedAsset`; case `.free(…)` → `.icon(…)`.

---

## v1.3.0 → v1.4.0

| Removed | Replacement |
|---|---|
| `.oudsForegroundStyle(_:)` | `.foregroundStyle(_:)` |
| `.oudsForegroundColor(_:)` | `.foregroundColor(_:)` |
| `.oudsBackground(_:)` | `.background(_:)` |
| `.oudsAccentColor(_:)` | `.accentColor(_:)` |
| `.oudsShadow(_:)` | `.shadow(_:)` |
| `.oudsBorder(style:width:radius:color:)` | `.border(style:width:radius:color:)` |
| `.oudsColoredSurface(_:)` | `.coloredSurface(_:)` |
| `.oudsGridMargin(_:)` | `.gridMargin(_:)` |
| `.oudsRequestAccessibleFocus(_:)` | `.requestAccessibleFocus(_:)` |
| `.oudsRequestAccessibleFocus(_:for:)` | `.requestAccessibleFocus(_:for:)` |
| `.oudsHorizontalDivider(dividerColor:)` | `.horizontal(color:)` |
| `.oudsVerticalDivider(color:)` | `.vertical(color:)` |
| `OUDSTabBar(selected: 0, count: 3) { … }` | `@State var selectedTab = 0; OUDSTabBar(selectedTab: $selectedTab, count: 3) { … }` |

---

## v1.4.0 → v2.0.0

### Renamed semantic tokens

| Old | New |
|---|---|
| `repositorySecondaryHigher` | `repositorySecondaryHigherHigh` |
| `overlayModalLight/Dark/` | `overlayModalSheetLight/Dark/` (drop `Modal`, add `Sheet`) |
| `xDefault`, `yDefault`, `blurDefault`, `spreadDefault` | `xElevated`, `yElevated`, `blurElevated`, `spreadElevated` |
| `colorDefaultLight/Dark` | `colorElevatedLight/Dark` |
| All `maxWidthType*` sizes | `maxWidth*` (remove `Type`) |
| Badge `spaceInset` | `spaceInsetMediumLarge` |
| Bar `colorActiveIndicator*` | `colorCurrentIndicator*` |
| Bar `opacityActiveIndicator*`, `borderRadiusActiveIndicator*`, `sizeWidthActiveIndicator*` | same with `Current` |

### Removed tokens

Remove: `blur160`, `opacityGrayLight80800`, `actionAccentLight/Dark/` (use `colorAccent` bar tokens), radio/checkbox `sizeIndicator` (use `listItem.sizeControlIndicator`), control item tokens: `sizeMaxHeightAssetsContainer`, `sizeLoader`, `sizeErrorIcon`, `borderRadiusItemOnly`, `colorBgHover/Focus/Pressed/Loading*`, `colorContentLoader*`, `spacePaddingInlineErrorIcon*`.

### Other changes

- `theme.charts.*` → `theme.colorsCharts.*`
- `OUDSToolBarItem.ActionType` `.icon` case: add new `badgeType` slot in pattern matching.

---

## v2.0.0 → v2.1.0

`theme.controlItem.spacePaddingBlockDensityCompactTopAlignmentTopText_container` → `spacePaddingBlockDensityCompactTopAlignmentTopTextContainer`

---

## v2.0.0 → v2.2.0 — OUDSBadge split

`OUDSBadge` is deprecated. Identify the variant and replace:

| If the call has… | Use |
|---|---|
| `count:` parameter | `OUDSBadgeCount(count, accessibilityLabel:status:size:)` — count is first unlabelled arg, type `UInt8` |
| `status:` of type `StatusWithIcon` (carries an icon) | `OUDSBadgeIcon(status:accessibilityLabel:size:)` |
| Neither | `OUDSBadgeStandard(accessibilityLabel:status:size:)` |

---

## v2.2.0 → v2.3.0 — OUDSImage migration

### Universal rule

All components that used `icon: Image`, `flipIcon: Bool`, `renderingMode:` as separate parameters now use `OUDSImage`:

```
icon: Image("x")                  →  OUDSImage(asset: Image("x"))
flipIcon: true                    →  OUDSImage(asset:, flipped: true)          [omit if false]
renderingMode: .original          →  OUDSImage(asset:, renderingMode: .original) [omit if .template]
```

### OUDSIcon → OUDSImage

`OUDSIcon` is a deprecated typealias. Global find-and-replace: `OUDSIcon(` → `OUDSImage(`.

### Components index

| Component | Old params removed | New param | Notes |
|---|---|---|---|
| `OUDSButton` | `icon:`, `flipIcon:`, `renderingMode:`, `accessibilityLabel:` | `image: OUDSImage` | `accessibilityLabel` moves **into** `OUDSImage` |
| `OUDSCheckboxItem` | `icon: Image?`, `flipIcon:`, `renderingMode:` | `image: OUDSImage?` | Renamed `icon:` → `image:` to resolve init ambiguity |
| `OUDSCheckboxItemIndeterminate` | `icon: Image?`, `flipIcon:`, `renderingMode:` | `image: OUDSImage?` | New `LocalizedStringKey` init added; renamed `icon:` → `image:` |
| `OUDSCheckboxPickerData` | `icon: Image?`, `renderingMode:` | `image: OUDSImage?` | Renamed `icon:` → `image:` to resolve init ambiguity |
| `OUDSRadioItem` | `icon: Image?`, `flipIcon:`, `renderingMode:` | `image: OUDSImage?` | Renamed `icon:` → `image:` to resolve init ambiguity |
| `OUDSRadioPickerData` | `icon: Image?` | `image: OUDSImage?` | Renamed `icon:` → `image:`; both the deprecated and the active init use a named `tag:` parameter |
| `OUDSSwitchItem` | `icon: Image?`, `flipIcon:`, `renderingMode:` | `image: OUDSImage?` | `isReversed` defaults to `true`; renamed `icon:` → `image:` |
| `OUDSFilterChip` | `icon: Image`, `renderingMode:` | `image: OUDSImage` | Renamed `icon:` → `image:`; no `flipIcon`; `accessibilityLabel` **stays on chip** |
| `OUDSSuggestionChip` | `icon: Image`, `renderingMode:` | `image: OUDSImage` | No `flipIcon`; `icon:` → `image:` for all variants |
| `OUDSChipPickerData.Layout` | cases `.icon(icon: Image, …)` / `.textAndIcon(text:icon:renderingMode:)` — still available | static factories `.icon(OUDSImage, accessibilityLabel:)` / `.textAndIcon(_ text: String, image: OUDSImage)` | The static factory's first argument has **no label** (`_`): drop the `text:` label when migrating from the enum case |
| `OUDSTag.Status` | `neutral/accent(icon: Image, flipIcon:, renderingMode:)` | `neutral/accent(image: OUDSImage)` | Deprecated static factories; parameter label renamed `icon:` → `image:`; other status unchanged |
| `OUDSLink` | `icon: Image?`, `renderingMode:` | `image: OUDSImage?` | Renamed `icon:` → `image:` to resolve init ambiguity; navigation inits unchanged. **Two-step trap**: if you first replaced `Image(…)` with `OUDSImage(asset: Image(…))` but kept the `icon:` label, you end up with `icon: OUDSImage(…)` which still compiles (no error) but is wrong — you must also rename the label to `image:` |
| `OUDSTextInput` | `leadingIcon: Image?`, `flipLeadingIcon:`, `leadingIconRenderingMode:` | `leadingImage: OUDSImage?` | Renamed `leadingIcon:` → `leadingImage:` to resolve init ambiguity |
| `OUDSTextInput.TrailingAction` | `icon: Image`, `flipIcon:`, `renderingMode:` | `image: OUDSImage` | — |

### ⚠ Residual init ambiguity — workaround

Even after the `icon:` → `image:` / `leadingIcon:` → `leadingImage:` rename, a call site that omits the image parameter entirely can still trigger a Swift compile-time ambiguity error, because the deprecated initialisers (`icon: Image? = nil`) and the active initialisers (`image: OUDSImage? = nil`) both match a call with no image argument at all.

**Symptom**: `error: ambiguous use of 'init(...)'` on a component call with no image argument.

**Fix**: Pass the image parameter explicitly as `nil` to force resolution toward the active init:

| Component | Add this to the call site |
|---|---|
| `OUDSCheckboxItem` | `image: nil` |
| `OUDSCheckboxItemIndeterminate` | `image: nil` |
| `OUDSCheckboxPickerData` | `image: nil` |
| `OUDSRadioItem` | `image: nil` |
| `OUDSRadioPickerData` | `image: nil` |
| `OUDSSwitchItem` | `image: nil` |
| `OUDSLink` | `image: nil` |
| `OUDSTextInput` | `leadingImage: nil` |

```swift
// ❌ ambiguous while deprecated inits coexist:
OUDSCheckboxItem("Label", isOn: $isOn)
OUDSRadioItem("Label", isOn: $isOn)
OUDSRadioPickerData(tag: "a", label: "Option A")
OUDSSwitchItem("Label", isOn: $isOn)
OUDSLink(text: "Learn more", size: .default) {}
OUDSTextInput(label: "Email", text: $text)

// ✅ unambiguous — active init selected:
// temporary — remove once deprecated inits are gone in v3
OUDSCheckboxItem("Label", isOn: $isOn, image: nil)
OUDSRadioItem("Label", isOn: $isOn, image: nil)
OUDSRadioPickerData(tag: "a", label: "Option A", image: nil) 
OUDSSwitchItem("Label", isOn: $isOn, image: nil)
OUDSLink(text: "Learn more", image: nil, size: .default) {}
// ⚠ leadingImage: comes AFTER placeholder:/prefix:/suffix: in the active init:
OUDSTextInput(label: "Email", text: $text, placeholder: "you@example.com", leadingImage: nil)
```

> **⚠ `OUDSTextInput` parameter order**: the active init signature is
> `label:, text:, placeholder:, prefix:, suffix:, leadingImage:, trailingAction:, …`
> A mechanical migration may insert `leadingImage: nil` right after `text:`, placing it **before** `placeholder:`.
> Always ensure `placeholder:` (and `prefix:`/`suffix:` if present) appears **before** `leadingImage:` in the call site.

This workaround is only needed until the deprecated initialisers are removed in v3.

---

## v2.3.0 → v3.0.0

**Backward compatibility**: None. All changes are breaking.

### Button component tokens — add `Default` suffix

15 size and space tokens for `OUDSButton` have been renamed. Add the `Default` suffix to each.

| Old (v2.3) | New (v3.0) |
|---|---|
| `sizeMaxHeightIconOnly` | `sizeMaxHeightIconOnlyDefault` |
| `sizeMinHeight` | `sizeMinHeightDefault` |
| `sizeMinWidth` | `sizeMinWidthDefault` |
| `sizeIcon` | `sizeIconDefault` |
| `sizeIconOnly` | `sizeIconOnlyDefault` |
| `sizeProgressIndicator` | `sizeProgressIndicatorDefault` |
| `spaceColumnGapIconChevron` | `spaceColumnGapIconChevronDefault` |
| `spaceColumnGapChevron` | `spaceColumnGapChevronDefault` |
| `spaceInsetIconOnly` | `spaceInsetIconOnlyDefault` |
| `spacePaddingBlock` | `spacePaddingBlockDefault` |
| `spacePaddingInlineChevronEnd` | `spacePaddingInlineChevronEndDefault` |
| `spacePaddingInlineChevronStart` | `spacePaddingInlineChevronStartDefault` |
| `spacePaddingInlineEndIconStart` | `spacePaddingInlineEndIconStartDefault` |
| `spacePaddingInlineIconNone` | `spacePaddingInlineIconNoneDefault` |
| `spacePaddingInlineStartIconEnd` | `spacePaddingInlineStartIconEndDefault` |

```swift
// Before (v2.3)
theme.button.sizeMinHeight
theme.button.spacePaddingBlock

// After (v3.0)
theme.button.sizeMinHeightDefault
theme.button.spacePaddingBlockDefault
```

**Required action**: for each row, global find-and-replace `theme.button.<oldName>` → `theme.button.<newName>`.

---

### Accordion component tokens — `ListItem` removed

| Old (v2.3) | New (v3.0) |
|---|---|
| `spacePaddingBlockBottomSlotListItemContainerMobile` | `spacePaddingBlockBottomSlotContainerMobile` |
| `spacePaddingBlockBottomSlotListItemContainerTablet` | `spacePaddingBlockBottomSlotContainerTablet` |

```swift
// Before (v2.3)
theme.accordion.spacePaddingBlockBottomSlotListItemContainerMobile

// After (v3.0)
theme.accordion.spacePaddingBlockBottomSlotContainerMobile
```

**Required action**: remove `ListItem` from the token names for `accordion` component.

---

### Alert Message component token — `sizeIcon` → `sizeAsset`

| Old (v2.3) | New (v3.0) |
|---|---|
| `sizeIcon` | `sizeAsset` |

```swift
// Before (v2.3)
theme.alertMessage.sizeIcon

// After (v3.0)
theme.alert.sizeAsset
```

**Required action**: replace `sizeIcon` by `sizeAsset` for `alertMessage` component.

---

### OUDSButton style — `.loading` → `.loading()`

The `OUDSButton.Style` enum case for loading now takes an optional `progress` parameter (nil for indeterminate, double for determinate percentage).

| Old (v2.3) | New (v3.0) |
|---|---|
| `style: .loading` | `style: .loading()` (indeterminate) |
| — | `style: .loading(progress: 0.75)` (determinate, 75%) |

```swift
// Before (v2.3)
OUDSButton(text: "Delete", style: .loading, size: .small) { }

// After (v3.0) — indeterminate
OUDSButton(text: "Delete", style: .loading(), size: .small) { }

// After (v3.0) — determinate with 75% progress
OUDSButton(text: "Delete", style: .loading(progress: 0.75), size: .small) { }
```

**Required action**: replace `style: .loading` with `style: .loading()` (or `.loading(progress: value)` for determinate).

---

### Tag component tokens — `Loader` → `ProgressIndicator`

| Old (v2.3) | New (v3.0) |
|---|---|
| `spaceInsetLoaderSmall` | `spaceInsetProgressIndicatorSmall` |
| `spaceInsetLoaderDefault` | `spaceInsetProgressIndicatorDefault` |

```swift
// Before (v2.3)
theme.tag.spaceInsetLoaderSmall

// After (v3.0)
theme.tag.spaceInsetProgressIndicatorSmall
```

**Required action**: replace `Loader` with `ProgressIndicator` in all `theme.tag` token names.

---

### OUDSTag — `hasLoader` removed, `progress` added

The `hasLoader: Bool` parameter has been removed from `OUDSTag(label:...)` and `OUDSTag(_ key:...)`.
Loading tags must now be built exclusively with the dedicated `loadingLabel:` / `loadingKey:` initializers,
which gained a new optional `progress: Double?` parameter (nil for indeterminate, double for determinate percentage).

| Old (v2.3) | New (v3.0) |
|---|---|
| `OUDSTag(label: "...", hasLoader: true)` | `OUDSTag(loadingLabel: "...")` (indeterminate) |
| — | `OUDSTag(loadingLabel: "...", progress: 0.75)` (determinate, 75%) |
| `OUDSTag(label: "...", hasLoader: false)` | `OUDSTag(label: "...")` (just drop the parameter) |

```swift
// Before (v2.3)
OUDSTag(label: "Processing...", hasLoader: true)

// After (v3.0) — indeterminate
OUDSTag(loadingLabel: "Processing...")

// After (v3.0) — determinate with 75% progress
OUDSTag(loadingLabel: "Processing...", progress: 0.75)
```

**Required action**: replace any `OUDSTag(label:hasLoader: true, ...)` / `OUDSTag(_ key:hasLoader: true, ...)` with `OUDSTag(loadingLabel:...)` / `OUDSTag(loadingKey:...)`, optionally passing `progress:`. If `hasLoader: false` was passed, just remove the parameter.

---

### Link component tokens — mixed rename

> Note the asymmetry: one token gains `Default`, the other loses it.

| Old (v2.3) | New (v3.0) |
|---|---|
| `spacePaddingBlock` | `spacePaddingBlockDefault` |
| `sizeMinWidthDefault` | `sizeMinWidth` |

```swift
// Before (v2.3)
theme.link.spacePaddingBlock
theme.link.sizeMinWidthDefault

// After (v3.0)
theme.link.spacePaddingBlockDefault
theme.link.sizeMinWidth
```

**Required action**: apply both renames independently; a bulk "add Default" pass will break `sizeMinWidth`.

---

### Removed: `icon.colorContentDefault`

The token `theme.icon.colorContentDefault` has been fully removed (was deprecated in v2.x).

```swift
// Before (v2.3)
theme.icon.colorContentDefault

// After (v3.0) — verify semantic equivalence before replacing
theme.colors.contentDefault
```

**Required action**: replace any use of `theme.icon.colorContentDefault` with `theme.colors.contentDefault`.

---

### Provider renamed: `controlItem` → `listItem`

The `controlItem` tokens provider no longer exists in Figma and has been removed from the Swift API.
This affects both the theme accessor and all public Swift types (classes, protocols).

```swift
// Before (v2.3)
theme.controlItem.someToken

// After (v3.0)
theme.listItem.someToken
```

**Required action**: global find-and-replace `theme.controlItem` → `theme.listItem` across the codebase.

All Swift types have been renamed accordingly:

| Old type (v2.3) | New type (v3.0) |
|---|---|
| `OrangeThemeControlItemComponentTokensProvider` | `OrangeThemeListItemComponentTokensProvider` |
| `OrangeCompactThemeControlItemComponentTokensProvider` | `OrangeCompactThemeListItemComponentTokensProvider` |
| `SoshThemeControlItemComponentTokensProvider` | `SoshThemeListItemComponentTokensProvider` |
| `WireframeThemeControlItemComponentTokensProvider` | `WireframeThemeListItemComponentTokensProvider` |
| `AllControlItemComponentTokensProvider` | `AllListItemComponentTokensProvider` |
| `ControlItemComponentTokens` | `ListItemComponentTokens` |

```swift
// Before (v2.3)
class MyProvider: OrangeThemeControlItemComponentTokensProvider { … }
let provider: AllControlItemComponentTokensProvider = MyProvider()

// After (v3.0)
class MyProvider: OrangeThemeListItemComponentTokensProvider { … }
let provider: AllListItemComponentTokensProvider = MyProvider()
```

**Required action**: rename all subclasses and type annotations referencing the old types above.

---

### OUDSChipPickerData.Layout — `.icon` and `.textAndIcon` cases replaced

Both layout cases of `OUDSChipPickerData.Layout` that accepted bare `Image` parameters have been removed and replaced by cases that accept `OUDSImage`.

| Old (v2.3) | New (v3.0) |
|---|---|
| `.icon(icon:accessibilityLabel:renderingMode:)` | `.image(image:)` |
| `.textAndIcon(text:icon:renderingMode:)` | `.textAndImage(text:image:)` |

```swift
// Before (v2.3)
.icon(icon: Image("someImage"), accessibilityLabel: "Foo", renderingMode: .original)
.textAndIcon(text: "Foo", icon: Image("someImage"), renderingMode: .original)

// After (v3.0)
.image(image: OUDSImage(asset: Image("someImage"), accessibilityLabel: "Foo", renderingMode: .original))
.textAndImage(text: "Foo", image: OUDSImage(asset: Image("someImage"), renderingMode: .original))
```

**Required action**:
- Replace `.icon(icon:accessibilityLabel:renderingMode:)` with `.image(image:)`, wrapping the asset, accessibility label and rendering mode into a single `OUDSImage`.
- Replace `.textAndIcon(text:icon:renderingMode:)` with `.textAndImage(text:image:)`, wrapping the asset and rendering mode into a single `OUDSImage`.

---

### OUDSBadgeIcon status — `neutral` and `accent` now accept `OUDSImage`

The `.neutral(icon:flipped:renderingMode:)` and `.accent(icon:flipped:renderingMode:)` cases of `OUDSBadgeIcon` status have been replaced: the three separate parameters are now grouped into a single `OUDSImage` passed as `image:`.

| Old (v2.3) | New (v3.0) |
|---|---|
| `.neutral(icon:flipped:renderingMode:)` | `.neutral(image: OUDSImage)` |
| `.accent(icon:flipped:renderingMode:)` | `.accent(image: OUDSImage)` |

```swift
// Before (v2.3)
.neutral(icon: Image("someImage"), flipped: false, renderingMode: .original)
.accent(icon: Image("someImage"), flipped: false, renderingMode: .original)

// After (v3.0)
.neutral(image: OUDSImage(asset: Image("someImage"), flipped: false, renderingMode: .original))
.accent(image: OUDSImage(asset: Image("someImage"), flipped: false, renderingMode: .original))
```

**Required action**:
- Replace `.neutral(icon:flipped:renderingMode:)` with `.neutral(image:)`, wrapping asset, flip flag and rendering mode into a single `OUDSImage`.
- Replace `.accent(icon:flipped:renderingMode:)` with `.accent(image:)`, same wrapping.

---

### Alert status — `icon:` parameter renamed to `image:` and made optional

The `.neutral(icon:)` and `.accent(icon:)` cases of alert status have two changes:
- The parameter label is renamed from `icon:` to `image:`.
- The type changes from `OUDSImage` (required) to `OUDSImage?` with a default value of `nil`, making the parameter optional.

| Old (v2.3) | New (v3.0) |
|---|---|
| `.neutral(icon: someOudsImage)` | `.neutral(image: someOudsImage)` |
| `.accent(icon: someOudsImage)` | `.accent(image: someOudsImage)` |
| — | `.neutral()` / `.accent()` (no image, new in v3.0) |

```swift
// Before (v2.3)
.neutral(icon: someOudsImage)
.accent(icon: someOudsImage)

// After (v3.0)
.neutral(image: someOudsImage)
.accent(image: someOudsImage)

// Also valid in v3.0 — no image (uses nil default)
.neutral()
.accent()
```

**Required action**:
- Replace `.neutral(icon:)` with `.neutral(image:)`.
- Replace `.accent(icon:)` with `.accent(image:)`.

---

### Modifier renamed: `forceOUDSLegacyTabBar` → `forceOUDSLegacyLayout`

The `.forceOUDSLegacyTabBar()` view modifier and its underlying `OUDSLegacyTabBarModifier` type have been renamed to reflect a broader layout scope.

| Old (v2.3) | New (v3.0) |
|---|---|
| `.forceOUDSLegacyTabBar()` | `.forceOUDSLegacyLayout()` |
| `OUDSLegacyTabBarModifier` | `OUDSLegacyLayoutModifier` |

```swift
// Before (v2.3)
SomeView().forceOUDSLegacyTabBar()
let modifier: OUDSLegacyTabBarModifier = ...

// After (v3.0)
SomeView().forceOUDSLegacyLayout()
let modifier: OUDSLegacyLayoutModifier = ...
```

**Required action**: global find-and-replace `forceOUDSLegacyTabBar` → `forceOUDSLegacyLayout` and `OUDSLegacyTabBarModifier` → `OUDSLegacyLayoutModifier`.

---

### OUDSLink indicator — `.back` → `.previous`

The `OUDSLink.Indicator` enum case for backward navigation has been renamed.

| Old (v2.3) | New (v3.0) |
|---|---|
| `.back` | `.previous` |

```swift
// Before (v2.3)
OUDSLink(text: "Back", indicator: .back, size: .default) { }

// After (v3.0)
OUDSLink(text: "Back", indicator: .previous, size: .default) { }
```

**Required action**: replace all `indicator: .back` with `indicator: .previous` in `OUDSLink` calls.

---

## v3.0.0 → v3.2.0

**Backward compatibility**: Fully source-compatible. All v3.0.0 call sites keep compiling; they produce deprecation warnings but still work. No API has been removed.

### OUDSListItemData — unified initializers with `OUDSTextualContent` and `.textual` label

> The six deprecated initializer overloads and `Label.text` were removed in v4.0.0. `Label.textual` keeps its name.

The six initializers of `OUDSListItemData` (one per combination of `String` / `some View` / `LocalizedStringKey` label × raw / `AttributedString` overline) are deprecated and replaced by two unified initializers:
- `init(label: Label, description:, overline:, extraLabel:, helperText:, textSlot:, bottomSlot:)`
- `init(label: some View, accessibilityLabel:, description:, overline:, extraLabel:, helperText:, textSlot:, bottomSlot:)`

They accept:
- a `OUDSListItemData.Label` for the label, with cases `.textual(OUDSTextualContent, isBold:)`, `.custom(AnyView, accessibilityLabel:)` and the **deprecated** `.text(String, isBold:)`;
- a `OUDSTextualContent?` (public, `@frozen` enum with `.raw(String)`, `.localized(LocalizedStringKey, tableName:, bundle:)` and `.rich(AttributedString)`) for each of `description`, `overline`, `extraLabel`, `helperText`.

Both `OUDSTextualContent` and `Label` conform to `ExpressibleByStringLiteral`: `label: "Foo"` is `.textual(.raw("Foo"), isBold: false)` and `description: "Bar"` is `.raw("Bar")`. Use `.textual(…)` rather than the deprecated `.text(…)` when targeting v3.2 or newer.

| Old (v3.0 — deprecated) | New (v3.2) |
|---|---|
| `OUDSListItemData(label: "Foo")` | `OUDSListItemData(label: .textual("Foo"))` |
| `OUDSListItemData(label: "Foo", hasBoldLabel: true)` | `OUDSListItemData(label: .textual("Foo", isBold: true))` |
| `OUDSListItemData(label: "Foo", description: "Bar", overline: "Over")` | unchanged |
| `OUDSListItemData(label: "Foo", overline: myAttributedString)` | `OUDSListItemData(label: "Foo", overline: .rich(myAttributedString))` |
| `OUDSListItemData(label: myView, accessibilityLabel: "Foo", overline: "Over")` | `OUDSListItemData(label: myView, accessibilityLabel: "Foo", overline: .raw("Over"))` |
| `OUDSListItemData(key: "foo.label")` | `OUDSListItemData(label: .textual(.localized("foo.label")))` |
| `Label.text("Foo", isBold: true)` | `Label.textual("Foo", isBold: true)` |

**New capability (v3.2)**: every textual field can now be a styled `AttributedString` or a localized string, not just `overline`:

```swift
// Before (v3.0) — only `overline` could be styled
OUDSListItemData(label: "Foo", overline: myStyledOverline)

// After (v3.2) — any textual field can be styled or localized
OUDSListItemData(
    label: .textual(.rich(myStyledLabel)),
    description: .rich(myStyledDescription),
    overline: .rich(myStyledOverline),
    extraLabel: .localized("extra.label.key"),
    helperText: "Plain string literal")
```

**Concrete example with colors:**

```swift
import OUDSSwiftUI
import SwiftUI

// Colored label (red)
let redLabel = AttributedString.from(
    text: "Payment problems",
    foregroundColor: Color(hexadecimalCode: theme.colors.repositoryNegativeHigh),
    font: .body
)

// Colored overline (green)
let greenOverline = AttributedString.from(
    text: "Services activated",
    foregroundColor: Color(hexadecimalCode: theme.colors.repositoryOpacityPositiveMedium),
    font: .body
)

// Colored extraLabel (orange)
let orangeExtra = AttributedString.from(
    text: "offers available",
    foregroundColor: .orange,
    font: .body
)

// Full example
OUDSStaticListItem(
    data: OUDSListItemData(
        label: .textual(.rich(redLabel)),
        description: .rich(AttributedString.from(
            text: "Action required",
            foregroundColor: Color(hexadecimalCode: theme.colors.repositoryOpacityWarningMedium),
            font: .body
        )),
        overline: .rich(greenOverline),
        extraLabel: .rich(orangeExtra)
    ),
    trailing: .badge(.count(OUDSBadgeCount(3, accessibilityLabel: "3", status: .negative, size: .medium)))
)
```

**Required action**:
- Replace `OUDSListItemData(label: "Foo")` (label alone, or with only `textSlot` / `bottomSlot`) with `OUDSListItemData(label: .textual("Foo"))`.
- Replace `hasBoldLabel: true` with `.textual("Foo", isBold: true)`.
- Replace `key: LocalizedStringKey` with `.textual(.localized(key, tableName:, bundle:))`.
- Replace `overline: myAttributedString` with `overline: .rich(myAttributedString)` and move the `overline:` parameter to its canonical position (after `description:` in the new init order).
- Replace any `Label.text(…)` with `.textual(…)`.

> **Literal pitfall**: the new initializers reuse the `label:` name of the deprecated ones, and `Label` / `AttributedString` are expressible by a string literal. Two forms may select a deprecated initializer (warning):
> - a bare literal label without any textual field, e.g. `OUDSListItemData(label: "Foo")`, or with only `textSlot` / `bottomSlot`: write `label: .textual("Foo")`;
> - a custom view label with a literal `overline`: write `overline: .raw("Over")`.
>
> With a literal label next to a literal `description`, `overline`, `extraLabel` or `helperText`, the new initializer is selected without warning.

### OUDSBulletList.Item — unified initializer with `OUDSTextualContent`

> The deprecated overloads described below were removed in v4.0.0.

The three initializers of `OUDSBulletList.Item` (`String`, `AttributedString`, `LocalizedStringKey` + `tableName:` / `bundle:`) are deprecated and replaced by a single one:
- `init(_ text: OUDSTextualContent, subListType:, subListTextStyle:, subListHasBoldText:, subItems:)`

A string literal is converted to `.raw(…)` without any warning: `OUDSBulletList.Item("Foo")` needs no change. The deprecated initializers are marked `@_disfavoredOverload`, so only calls passing a `String` or `AttributedString` **variable** (or a `LocalizedStringKey`) warn.

| Old (deprecated) | New (v3.2) |
|---|---|
| `OUDSBulletList.Item("Foo")` (literal) | unchanged |
| `OUDSBulletList.Item(someString)` | `OUDSBulletList.Item(.raw(someString))` |
| `OUDSBulletList.Item(myAttributedString)` | `OUDSBulletList.Item(.rich(myAttributedString))` |
| `OUDSBulletList.Item(LocalizedStringKey("key"), tableName: t, bundle: b)` | `OUDSBulletList.Item(.localized("key", tableName: t, bundle: b))` |

**Required action**:
- Replace `Item(myAttributedString)` with `Item(.rich(myAttributedString))`.
- Replace `Item(someStringVariable)` with `Item(.raw(someStringVariable))`.
- Replace `Item(LocalizedStringKey(…), tableName:, bundle:)` with `Item(.localized(…, tableName:, bundle:))`.

### OUDSAlertMessage — unified initializers with `OUDSTextualContent`

> The eight deprecated initializer overloads described below were removed in v4.0.0.

The eight initializers of `OUDSAlertMessage` (label `String` / `LocalizedStringKey` × `description` `String` / `AttributedString` × `bulletList` `[String]` / `[AttributedString]`) are deprecated and replaced by two:
- `init(label: String, status:, description: OUDSTextualContent?, bulletList: [OUDSTextualContent], link:, onClose:)`
- `init(_ key: LocalizedStringKey, tableName:, bundle:, status:, description: OUDSTextualContent?, bulletList: [OUDSTextualContent], link:, onClose:)`

String literals are converted to `.raw(…)` without warning (`description: "Foo"`, `bulletList: ["A", "B"]` need no change). The deprecated initializers are `@_disfavoredOverload`: only calls passing `String` / `AttributedString` **variables** warn.

| Old (deprecated) | New (v3.2) |
|---|---|
| `description: "Foo"`, `bulletList: ["A", "B"]` (literals) | unchanged |
| `description: someString` | `description: .raw(someString)` |
| `description: myAttributedString` | `description: .rich(myAttributedString)` |
| `bulletList: someStrings` | `bulletList: someStrings.map { .raw($0) }` |
| `bulletList: myAttributedStrings` | `bulletList: myAttributedStrings.map { .rich($0) }` |

**Required action**:
- Replace `description: myAttributedString` with `description: .rich(myAttributedString)`.
- Replace `description: someStringVariable` with `description: .raw(someStringVariable)`.
- Replace `bulletList` variables of `[String]` / `[AttributedString]` with arrays of `.raw(…)` / `.rich(…)`; an array literal can mix raw literals, `.localized(…)` and `.rich(…)`.

> **Literal pitfall**: with the `LocalizedStringKey` initializer, a bare `description: "abc"` may select a deprecated initializer (warning), because `AttributedString` is expressible by a string literal. Use `description: .raw("abc")`.

### OUDSSwitchItem — unified initializers with `OUDSTextualContent`

> The deprecated overloads described below were removed in v4.0.0.

The four initializers of `OUDSSwitchItem` (label `String` / `LocalizedStringKey` × `errorText` `String?` / `AttributedString`) are deprecated and replaced by two taking `errorText: OUDSTextualContent? = nil`.

| Old (deprecated) | New (v3.2) |
|---|---|
| `errorText: someString` or `errorText: "Message"` | `errorText: .raw(…)` |
| `errorText: myAttributedString` | `errorText: .rich(myAttributedString)` |
| `errorText: nil` / omitted | unchanged |

> **Literal pitfall**: a bare `errorText: "abc"` may select a deprecated initializer (warning), because `AttributedString` is expressible by a string literal. Always write `errorText: .raw("abc")`.

**Required action**:
- Replace `errorText: myAttributedString` with `errorText: .rich(myAttributedString)`.
- Replace `errorText: someString` / `errorText: "Message"` with `errorText: .raw(…)`.

### OUDSCheckboxItem — unified initializers with `OUDSTextualContent`

> The deprecated overloads described below were removed in v4.0.0.

The four initializers of `OUDSCheckboxItem` (label `String` / `LocalizedStringKey` × `errorText` `String?` / `AttributedString`) are deprecated and replaced by two taking `errorText: OUDSTextualContent? = nil`.

| Old (deprecated) | New (v3.2) |
|---|---|
| `errorText: someString` or `errorText: "Message"` | `errorText: .raw(…)` |
| `errorText: myAttributedString` | `errorText: .rich(myAttributedString)` |
| `errorText: nil` / omitted | unchanged |

> **Literal pitfall**: a bare `errorText: "abc"` may select a deprecated initializer (warning), because `AttributedString` is expressible by a string literal. Always write `errorText: .raw("abc")`.

**Required action**:
- Replace `errorText: myAttributedString` with `errorText: .rich(myAttributedString)`.
- Replace `errorText: someString` / `errorText: "Message"` with `errorText: .raw(…)`.

### OUDSRadioItem — unified initializers with `OUDSTextualContent`

> The deprecated overloads described below were removed in v4.0.0.

The four initializers of `OUDSRadioItem` (label `String` / `LocalizedStringKey` × `errorText` `String?` / `AttributedString`) are deprecated and replaced by two taking `errorText: OUDSTextualContent? = nil`.

| Old (deprecated) | New (v3.2) |
|---|---|
| `errorText: someString` or `errorText: "Message"` | `errorText: .raw(…)` |
| `errorText: myAttributedString` | `errorText: .rich(myAttributedString)` |
| `errorText: nil` / omitted | unchanged |

> **Literal pitfall**: a bare `errorText: "abc"` may select a deprecated initializer (warning), because `AttributedString` is expressible by a string literal. Always write `errorText: .raw("abc")`.

**Required action**:
- Replace `errorText: myAttributedString` with `errorText: .rich(myAttributedString)`.
- Replace `errorText: someString` / `errorText: "Message"` with `errorText: .raw(…)`.

### OUDSCheckboxItemIndeterminate — `errorText` as `OUDSTextualContent`

> The deprecated overloads described below were removed in v4.0.0.

The two initializers of `OUDSCheckboxItemIndeterminate` (label `String` / `LocalizedStringKey`) now take `errorText: OUDSTextualContent? = nil` instead of `errorText: String? = nil`; the former ones are deprecated. The error can now also be localized or rich.

| Old (deprecated) | New (v3.2) |
|---|---|
| `errorText: someString` | `errorText: .raw(someString)` |
| `errorText: "Message"` (literal), `nil` / omitted | unchanged (no warning, there is no `AttributedString` initializer to compete) |

**Required action**:
- Replace `errorText: someStringVariable` with `errorText: .raw(someStringVariable)`.

### OUDSPinCodeInput — unified initializer and `textualError` status

> In v4.0.0, the deprecated overloads and error cases described below were removed, and `.textualError(message:)` was renamed `.error(message:)`.

The three initializers of `OUDSPinCodeInput` (`helperText` `String?` / `AttributedString` / `helperText key: LocalizedStringKey` + `tableName:` + `bundle:`) are deprecated and replaced by one taking `helperText: OUDSTextualContent? = nil`.
`Status.error(message: String)` and `Status.richError(message: AttributedString)` are deprecated and replaced by `Status.textualError(message: OUDSTextualContent)` in v3.2.

| Old (deprecated) | New (v3.2) |
|---|---|
| `helperText: someString` or `helperText: "Message"` | `helperText: .raw(…)` |
| `helperText: myAttributedString` | `helperText: .rich(myAttributedString)` |
| `helperText: LocalizedStringKey("key"), tableName: t, bundle: b` | `helperText: .localized("key", tableName: t, bundle: b)` |
| `status: .error(message: "Message")` | `status: .textualError(message: "Message")` |
| `status: .richError(message: myAttributedString)` | `status: .textualError(message: .rich(myAttributedString))` |

> **Literal pitfall**: a bare `helperText: "abc"` may select a deprecated initializer (warning), because `AttributedString` and `LocalizedStringKey` are expressible by a string literal. Always write `helperText: .raw("abc")`.

**Required action**:
- Replace `helperText: myAttributedString` with `helperText: .rich(myAttributedString)`.
- Replace `helperText: someString` / `helperText: "Message"` with `helperText: .raw(…)`.
- Replace `helperText: LocalizedStringKey(…), tableName:, bundle:` with `helperText: .localized(…, tableName:, bundle:)`.
- Replace `.error(message:)` / `.richError(message:)` with `.textualError(message:)`.

### OUDSTextInput — unified initializers and `textualError` status

> In v4.0.0, the four deprecated initializer overloads and the deprecated error cases described below were removed. `.textualError(message:)` was renamed `.error(message:)`.

The four initializers of `OUDSTextInput` (label `String` / `LocalizedStringKey` × `helperText` `String?` / `AttributedString`) are deprecated and replaced by two taking `helperText: OUDSTextualContent? = nil`.
`OUDSTextInput.Status.error(message: String)` and `.richError(message: AttributedString)` are deprecated and replaced by `.textualError(message: OUDSTextualContent)` in v3.2. This `Status` is also used by `OUDSPasswordInput`.

| Old (deprecated) | New (v3.2) |
|---|---|
| `helperText: someString` or `helperText: "Message"` | `helperText: .raw(…)` |
| `helperText: myAttributedString` | `helperText: .rich(myAttributedString)` |
| `status: .error(message: "Message")` | `status: .textualError(message: "Message")` |
| `status: .richError(message: myAttributedString)` | `status: .textualError(message: .rich(myAttributedString))` |

> **Literal pitfall**: a bare `helperText: "abc"` may select a deprecated initializer (warning), because `AttributedString` is expressible by a string literal. Always write `helperText: .raw("abc")`.

**Required action**:
- Replace `helperText: myAttributedString` with `helperText: .rich(myAttributedString)`.
- Replace `helperText: someString` / `helperText: "Message"` with `helperText: .raw(…)`.
- Replace `.error(message:)` / `.richError(message:)` with `.textualError(message:)`.

### OUDSPasswordInput — unified initializers with `OUDSTextualContent`

> The deprecated overloads described below were removed in v4.0.0.

The four initializers of `OUDSPasswordInput` (label `String` / `LocalizedStringKey` × `helperText` `String?` / `AttributedString`) are deprecated and replaced by two taking `helperText: OUDSTextualContent? = nil`.
Its `status` is `OUDSTextInput.Status`: use `.textualError(message:)` (see the `OUDSTextInput` section).

| Old (deprecated) | New (v3.2) |
|---|---|
| `helperText: someString` or `helperText: "Message"` | `helperText: .raw(…)` |
| `helperText: myAttributedString` | `helperText: .rich(myAttributedString)` |

> **Literal pitfall**: a bare `helperText: "abc"` may select a deprecated initializer (warning), because `AttributedString` is expressible by a string literal. Always write `helperText: .raw("abc")`.

**Required action**:
- Replace `helperText: myAttributedString` with `helperText: .rich(myAttributedString)`.
- Replace `helperText: someString` / `helperText: "Message"` with `helperText: .raw(…)`.

### OUDSTextArea — `textual` helper text and `textualError` status

> In v4.0.0, the deprecated helper text and error status cases described below were removed. `.textualError(message:)` was renamed `.error(message:)`, while `HelperText.textual(_:)` kept its name.

`OUDSTextArea` has no initializer to deprecate, but its enums changed:
- `HelperText.plain(String)` and `.rich(AttributedString)` are deprecated and replaced by `HelperText.textual(OUDSTextualContent)` (`.charactersMaxCount(_:)` is unchanged).
- `Status.error(message: String)` and `.richError(message: AttributedString)` are deprecated and replaced by `Status.textualError(message: OUDSTextualContent)` in v3.2.

| Old (deprecated) | New (v3.2) |
|---|---|
| `helperText: .plain("Message")` | `helperText: .textual("Message")` |
| `helperText: .plain(someString)` | `helperText: .textual(.raw(someString))` |
| `helperText: .rich(myAttributedString)` | `helperText: .textual(.rich(myAttributedString))` |
| `status: .error(message: "Message")` | `status: .textualError(message: "Message")` |
| `status: .richError(message: myAttributedString)` | `status: .textualError(message: .rich(myAttributedString))` |

**Required action**:
- Replace `.plain(…)` with `.textual(…)` (a literal is enough, a `String` variable needs `.raw(…)`).
- Replace `.rich(myAttributedString)` with `.textual(.rich(myAttributedString))`.
- Replace `.error(message:)` / `.richError(message:)` with `.textualError(message:)`.

---

## v3.2.0 → v3.3.0

### List item token — renamed with a deprecated alias

| Old (v3.2 — deprecated in v3.3) | New (v3.3) |
|---|---|
| `theme.listItem.colorBgBadgeSafetyArea` | `theme.listItem.colorBadgeSafetyArea` |

The old property remains available as a deprecated alias forwarding to the new token. It is **not removed**.

**Required action**:
- Rename `colorBgBadgeSafetyArea` to `colorBadgeSafetyArea` in list item token usages.
- Rename custom provider declarations and overrides, including `OrangeThemeListItemComponentTokensProvider` subclasses.
- Update associated tests.

### PIN code input tokens — digit input width names

| Old (v3.2 — deprecated in v3.3) | New (v3.3) |
|---|---|
| `theme.pinCodeInput.sizeMinWidth` | `theme.pinCodeInput.sizeMinWidthDigitInput` |
| `theme.pinCodeInput.sizeMaxWidth` | `theme.pinCodeInput.sizeMaxWidthDigitInput` |

The old names remain available as deprecated aliases forwarding to the new tokens. They are **not removed**.

```swift
// Before (v3.2)
theme.pinCodeInput.sizeMinWidth
theme.pinCodeInput.sizeMaxWidth

// After (v3.3)
theme.pinCodeInput.sizeMinWidthDigitInput
theme.pinCodeInput.sizeMaxWidthDigitInput
```

**Required action**:
- Rename both tokens in PIN code input usages and custom provider declarations/overrides, including `OrangeThemePinCodeInputComponentTokensProvider` subclasses.
- Update associated tests. Components now read the new tokens, so overriding only the deprecated properties does not customize their rendering.
- Scope the rename to PIN code input tokens. Do not globally replace `sizeMinWidth` or `sizeMaxWidth`: other components still use these names.

### Text input tokens — helper text and action spacing names

| Old (v3.2 — deprecated in v3.3) | New (v3.3) |
|---|---|
| `theme.textInput.spacePaddingBlockTopHelperText` | `theme.textInput.spacePaddingBlockHelperText` |
| `theme.textInput.spacePaddingInlineTrailingAction` | `theme.textInput.spacePaddingInlineLeadingTrailingAction` |

The old names remain deprecated requirements in `TextInputComponentTokens`. They are **not removed from the protocol**.

```swift
// Before (v3.2)
theme.textInput.spacePaddingBlockTopHelperText
theme.textInput.spacePaddingInlineTrailingAction

// After (v3.3)
theme.textInput.spacePaddingBlockHelperText
theme.textInput.spacePaddingInlineLeadingTrailingAction
```

**Required action**:
- Rename both tokens in text input usages and custom provider declarations/overrides, including `OrangeThemeTextInputComponentTokensProvider` subclasses.
- Update associated tests. Components now read the new tokens, so overriding only the deprecated properties does not customize their rendering.
- Scope the rename to text input tokens; do not blindly replace similarly named properties of other components.

### Semantic color tokens — overlays renamed

| Old (v3.2 — deprecated in v3.3) | New (v3.3) |
|---|---|
| `theme.colors.overlayFloating` | `theme.colors.overlaySticky` |
| `theme.colors.overlayFloatingLight` | `theme.colors.overlayStickyLight` |
| `theme.colors.overlayFloatingDark` | `theme.colors.overlayStickyDark` |

All four themes retain the old names as deprecated aliases forwarding to the new tokens.
`overlaySticky` combines `overlayStickyLight` and `overlayStickyDark`, preserving each theme's values.

**Required action**:
- Rename usages, custom color provider declarations/overrides and associated tests.
- Implement the new requirements in custom `ColorSemanticTokens` / `ColorMultipleSemanticTokens` conformances.
- Override the new names, not just the deprecated aliases, to customize values consumed by updated code.

### Semantic color tokens — inverse status and transparent inverse removed

Remove usages, custom provider declarations/overrides and tests for:
- `contentStatusInversePositiveLight` / `contentStatusInversePositiveDark`
- `contentStatusInverseInfoLight` / `contentStatusInverseInfoDark`
- `contentStatusInverseWarningLight` / `contentStatusInverseWarningDark`
- `contentStatusInverseNegativeLight` / `contentStatusInverseNegativeDark`
- `opacityTransparentInverseLight` / `opacityTransparentInverseDark`
- `opacityTransparentInverse` (light/dark composite)

These tokens are **removed**, not deprecated: they are internal to Figma, not a Swift `internal` API.
Do not invent an automatic replacement or mechanically map them to non-inverse status/transparent tokens.

**Preserve** `opacityTransparent`, `opacityTransparentLight` and `opacityTransparentDark`.
Only the **inverse** transparent family is removed. Never match `opacityTransparent*` broadly when deleting tokens.

### Icon tokens — inverse warning shapes removed

Remove usages, custom provider declarations and overrides of:
- `theme.icon.colorContentStatusWarningInverseInternalShape`
- `theme.icon.colorContentStatusWarningInverseExternalShape`

**Do not invent an automatic replacement**, including a mechanical mapping to non-inverse warning shape tokens.

### Raw font token — `familyMonospaceMonaco` removed

`FontRawTokens.familyMonospaceMonaco` is **removed**, not deprecated, in v3.3.0 (tokens library v2.8.0).
There is no automatic replacement. Choose a remaining font family according to the application's needs;
do not mechanically substitute Menlo or another font as if it were equivalent to Monaco.

### OUDSNavigationLink — unified initializer with `OUDSListItemData`

> The two deprecated initializer overloads described below were removed in v4.0.0.

`OUDSNavigationLink` has a new `init(data:indicatorType:leading:trailing:style:destination:)` accepting an `OUDSListItemData`
and optional `leading` / `trailing` elements, like `OUDSNavigationListItem`.
The `init(title:hasBoldLabel:…)` and `init(_ key: LocalizedStringKey, tableName:bundle:hasBoldLabel:…)` initializers are deprecated
(they forward to the new one, only a warning is emitted).

| Before (deprecated) | After |
|---|---|
| `OUDSNavigationLink(title: "T") { … }` | `OUDSNavigationLink(data: .init(label: .textual("T"))) { … }` |
| `OUDSNavigationLink(title: "T", hasBoldLabel: true) { … }` | `OUDSNavigationLink(data: .init(label: .textual("T", isBold: true))) { … }` |
| `OUDSNavigationLink("key", tableName: t, bundle: b) { … }` | `OUDSNavigationLink(data: .init(label: .textual(.localized("key", tableName: t, bundle: b)))) { … }` |

`hasBoldLabel` moves into `.textual(_, isBold:)`. The navigation title is the label of `data`.
With `indicatorType: .previous`, `leading` is ignored.

---

## Verification checklist

```bash
swift build

swift build 2>&1 | grep -i "deprecated" | grep -iv "apple\|system\|swift\|foundation"

# v3.3.0 token rename and removals — must return nothing in migrated application sources.
# The OUDS library itself still declares the deprecated list item alias.
grep -rnE \
  'colorBgBadgeSafetyArea|colorContentStatusWarningInverseInternalShape|colorContentStatusWarningInverseExternalShape' \
  --include="*.swift" .

# v3.3.0 PIN code input width renames — must return nothing in migrated application sources.
grep -rnE \
  'pinCodeInput[.]size(Min|Max)Width([^[:alnum:]_]|$)' \
  --include="*.swift" .
# Also inspect custom PIN code token providers: accessor-based grep does not detect their overrides.

# v3.3.0 text input spacing renames — must return nothing in migrated application sources.
grep -rnE \
  'textInput[.](spacePaddingBlockTopHelperText|spacePaddingInlineTrailingAction)([^[:alnum:]_]|$)' \
  --include="*.swift" .
# Also inspect custom text input token providers: accessor-based grep does not detect their overrides.

# v3.3.0 semantic colors — must return nothing in migrated application sources.
# The OUDS library intentionally retains deprecated overlayFloating* aliases.
# Non-inverse opacityTransparent* tokens remain valid and must not be deleted.
grep -rnE \
  'contentStatusInverse|opacityTransparentInverse|overlayFloating' \
  --include="*.swift" .

# v3.3.0 removed raw font token — must return nothing in migrated application sources.
grep -rnF 'familyMonospaceMonaco' --include="*.swift" .

# v3.0 breaking changes — must return nothing
grep -rn \
  "theme\.controlItem\|icon\.colorContentDefault\|spaceInsetLoader\|\.sizeMaxHeightIconOnly\b\|\.sizeMinHeight\b\|\.sizeMinWidth\b\|\.sizeIcon\b\|\.sizeIconOnly\b\|\.sizeProgressIndicator\b\|\.spaceColumnGapIconChevron\b\|\.spaceColumnGapChevron\b\|\.spaceInsetIconOnly\b\|\.spacePaddingBlock\b\|\.spacePaddingInlineChevronEnd\b\|\.spacePaddingInlineChevronStart\b\|\.spacePaddingInlineEndIconStart\b\|\.spacePaddingInlineIconNone\b\|\.spacePaddingInlineStartIconEnd\b\|Layout\.icon(icon:\|\.textAndIcon\b\|indicator: \.back\b\|\.neutral(icon:\|\.accent(icon:\|neutral(icon:\|accent(icon:\|OrangeThemeControlItemComponentTokensProvider\|OrangeCompactThemeControlItemComponentTokensProvider\|SoshThemeControlItemComponentTokensProvider\|WireframeThemeControlItemComponentTokensProvider\|AllControlItemComponentTokensProvider\|ControlItemComponentTokens\|forceOUDSLegacyTabBar\|OUDSLegacyTabBarModifier\|hasLoader:" \
  --include="*.swift" .

# v2.x deprecated symbols — must return nothing
grep -rn \
  "OUDSBadge\b\|OUDSIcon\b\|icon: Image\|leadingIcon: Image\|flipIcon\|renderingMode:\|spacePaddingBlockDensityCompactTopAlignmentTopText_container\|buttonBorderRadius\|buttonBorderWidth\|Multiple.*Tokens\b\|OrangeBusinessTools\|oudsVerticalSizeClass\|UnorderedIcon\|\.ouds[A-Z]" \
  --include="*.swift" .

# v2.3.0 init label disambiguation — must return nothing
grep -rn \
  "icon: OUDSImage\|leadingIcon: OUDSImage" \
  --include="*.swift" .

# v3.2.0 deprecated OUDSListItemData String/AttributedString initializers and Label.text.
# A warning-free call site uses `label: .textual(…)` and OUDSTextualContent for other fields.
grep -rnE \
  'OUDSListItemData\(\s*label:|OUDSListItemData\([^)]*hasBoldLabel:|OUDSListItemData\([^)]*key:|label:\s*\.text\(' \
  --include="*.swift" .

# v3.2.0 deprecated initializers taking String / AttributedString (OUDSBulletList.Item, OUDSAlertMessage, OUDSSwitchItem…).
# No reliable grep exists, string literals remain valid. Rely on the build warnings, they all mention `OUDSTextualContent`.
# Fix a variable with `.raw(var)` / `.rich(var)`, and a bare literal flagged as deprecated with `.raw("…")`.
swift build 2>&1 | grep -i "deprecated" | grep -i "OUDSTextualContent"

swift test
```

---

## v3.3.0 → v4.0.0

### Typography — new default values

In both the `String` and `LocalizedStringKey` initializers, `OUDSHeading`'s `hasMarker` argument defaults to `true` (was `false`), `OUDSLabel` size defaults to `.xLarge` (was `.medium`), and `OUDSBody` size defaults to `.large` (was `.medium`). Existing calls still compile, but review calls that omit these arguments for visual changes.

To preserve the v3.3 appearance, pass `hasMarker: false` to `OUDSHeading` and `size: .medium` to `OUDSLabel` and `OUDSBody`. The marker only appears for `.large` headings in themes that support it. The `OUDSHeading` initializers with `coloredText:` are unchanged.

### Tag — muted appearance by default

In v4.0.0, `OUDSTag` defaults to `.muted` instead of `.emphasized` for both `String` and `LocalizedStringKey` labels. Calls that omit `appearance:` still compile. To preserve the v3.3 appearance, pass `appearance: .emphasized` explicitly. Loading tags (`loadingLabel:` and `loadingKey:`) still use `.emphasized` and need no changes.

### PIN code input — four characters by default

In v4.0.0, `OUDSPinCodeInput` defaults to `length: .four` instead of `.six`. Calls to the remaining initializer that omit `length:` now expect four characters. If the calling flow still expects six, pass `length: .six` explicitly: `OUDSPinCodeInput($pinCode, length: .six)`.

### PIN code input — deprecated initializers removed and error status unified

The three `OUDSPinCodeInput` initializers deprecated in v3.2.0 are removed. Use `helperText: OUDSTextualContent?`: wrap `String` in `.raw(message)`, use `message.map(OUDSTextualContent.raw)` for `String?`, and wrap `AttributedString` in `.rich(message)`. For a localized key, use `helperText: .localized(key, tableName: table, bundle: bundle)` and move `tableName:` and `bundle:` into `.localized(...)`. String literals, `nil`, and omitted helper text need no conversion. Pass `length: .six` if the old initializer's six-character default is still required.

`OUDSPinCodeInput.Status` now has only `.enabled` and `.error(message: OUDSTextualContent)`:

- `.error(message: stringVariable)` → `.error(message: .raw(stringVariable))`; a string literal still works directly.
- `.richError(message: attributedMessage)` → `.error(message: .rich(attributedMessage))`.
- `.textualError(message: content)` → `.error(message: content)`; keep the existing raw, localized, or rich payload.

Update switches over `OUDSPinCodeInput.Status` to match only `.enabled` and `.error(message:)`. Do not apply these changes to other components' status types.

### Standard and icon badges — extra small by default

In v4.0.0, `OUDSBadgeStandard` and `OUDSBadgeIcon` default to `size: .extraSmall` instead of `.medium`, for both plain and localized accessibility labels. Calls that omit `size:` still compile but display a smaller badge. Pass `size: .medium` explicitly to preserve the v3.3 appearance. `OUDSBadgeCount` still defaults to `.medium`.

### Alert message — neutral status by default

In v4.0.0, `OUDSAlertMessage` defaults to `status: .neutral(image: nil)` instead of `.positive`, for both plain and localized labels. Calls that omit `status:` still compile but display a neutral alert without an icon. Pass `status: .positive` explicitly to preserve the v3.3 appearance.

### Alert message — deprecated description and bullet list initializers removed

v4.0.0 removes the eight `OUDSAlertMessage` overloads deprecated in v3.2.0. For either a plain or localized label, use the initializers taking `description: OUDSTextualContent?` and `bulletList: [OUDSTextualContent]`:

- `String` description → `description: .raw(details)`.
- `String?` description → `description: details.map(OUDSTextualContent.raw)` to preserve `nil`.
- `AttributedString` description → `description: .rich(details)`.
- `[String]` bullets → `bulletList: items.map(OUDSTextualContent.raw)`.
- `[AttributedString]` bullets → `bulletList: items.map(OUDSTextualContent.rich)`.

String literals and arrays of string literals still work unchanged. So do omitted arguments, `description: nil`, and `bulletList: []`. This removal does not change `status:`; see the separate default change above.

### Skeleton — vertical padding by default

In v4.0.0, both `OUDSSkeleton` initializers default to `securityMargin: true` instead of `false`. Calls that omit `securityMargin:` still compile, but add vertical padding when the skeleton is visible. Pass `securityMargin: false` explicitly to preserve the v3.3 layout. The `.skeleton(...)` view modifiers still default to `false`.

### Bullet list — brand-colored bullets by default

In v4.0.0, `OUDSBulletList` defaults to branded unordered bullets when `type:` is omitted, and `.unordered` defaults to `isBranded: true` instead of `false`. Calls still compile. To preserve the v3.3 appearance, use `type: .unordered(isBranded: false)` or `subListType: .unordered(isBranded: false)` for an explicit nested override. Ordered lists are unaffected.

### Bullet list item — deprecated initializers removed

v4.0.0 removes the three `OUDSBulletList.Item` overloads deprecated in v3.2.0. Use the unified `OUDSTextualContent` initializer:

- `String` variable → `OUDSBulletList.Item(.raw(text))`.
- `AttributedString` → `OUDSBulletList.Item(.rich(attributedText))`.
- `LocalizedStringKey` → `OUDSBulletList.Item(.localized(key, tableName: table, bundle: bundle))`; move any `tableName:` and `bundle:` arguments into `.localized(...)`.

String literals and sublist arguments (including the trailing builder) are unchanged. Review build errors at `OUDSBulletList.Item` call sites; the old overloads no longer emit deprecation warnings because they are gone.

### Checkbox items — deprecated error text initializers removed

v4.0.0 removes the error-text overloads deprecated in v3.2.0: four on `OUDSCheckboxItem` (`String?` or `AttributedString` error text) and two on `OUDSCheckboxItemIndeterminate` (`String?` only). For both components, plain and localized labels use the initializers taking `errorText: OUDSTextualContent?`.

- `String` variable → `errorText: .raw(message)`.
- `String?` variable → `errorText: message.map(OUDSTextualContent.raw)` to preserve `nil`.
- `AttributedString` (`OUDSCheckboxItem` only) → `errorText: .rich(message)`.

String literals, `nil`, and omitted error text still work unchanged.

### Radio and switch items — deprecated error text initializers removed

v4.0.0 removes four overloads each from `OUDSRadioItem` and `OUDSSwitchItem` that were deprecated in v3.2.0 and took `String?` or `AttributedString` as `errorText:`. Use the `errorText: OUDSTextualContent?` initializers for both plain and localized labels:

- `String` variable → `errorText: .raw(message)`.
- `String?` variable → `errorText: message.map(OUDSTextualContent.raw)` to preserve `nil`.
- `AttributedString` → `errorText: .rich(message)`.

String literals, `nil`, and omitted error text still work unchanged.

### Password and text inputs — deprecated helper text initializers removed

v4.0.0 removes four overloads each from `OUDSPasswordInput` and `OUDSTextInput` that were deprecated in v3.2.0 and took `String?` or `AttributedString` as `helperText:`. For both components, use the `helperText: OUDSTextualContent?` initializers for plain and localized labels:

- `String` variable → `helperText: .raw(message)`.
- `String?` variable → `helperText: message.map(OUDSTextualContent.raw)` to preserve `nil`.
- `AttributedString` → `helperText: .rich(message)`.

String literals, `nil`, and omitted helper text still work unchanged. For `status:`, see the separate change below.

### Text area, text input, and password input — error status unified

v4.0.0 removes the error cases deprecated in v3.2.0 from `OUDSTextArea.Status` and `OUDSTextInput.Status`, and renames `.textualError(message:)` to `.error(message: OUDSTextualContent)`. This also applies to `OUDSPasswordInput`, which uses `OUDSTextInput.Status`:

- `.error(message: stringVariable)` → `.error(message: .raw(stringVariable))`; a string literal still works directly.
- `.richError(message: attributedMessage)` → `.error(message: .rich(attributedMessage))`.
- `.textualError(message: content)` → `.error(message: content)`; keep the existing raw, localized, or rich payload.

In switches, consolidate the error branches into `case let .error(message)`, whose payload is now `OUDSTextualContent`. The `.enabled`, `.loading`, `.readOnly`, and `.disabled` cases are unchanged.

### Text area — deprecated helper text cases removed

v4.0.0 removes `OUDSTextArea.HelperText.plain(String)` and `.rich(AttributedString)`, deprecated in v3.2.0. Migrate to `.textual(OUDSTextualContent)`:

- `helperText: .plain("Message")` → `helperText: .textual("Message")`.
- `helperText: .plain(message)` for a `String` variable → `helperText: .textual(.raw(message))`.
- `helperText: .rich(message)` for an `AttributedString` → `helperText: .textual(.rich(message))`.

In switches over `HelperText`, use `case let .textual(content)` for all textual formats. `.charactersMaxCount(UInt16)` is unchanged.

### List item data — deprecated initializers and `Label.text` removed

The six `OUDSListItemData` initializers deprecated in v3.2.0 are removed in v4.0.0. Use the `Label` initializer for textual labels or keep `label: view, accessibilityLabel: label` for custom views:

- `label: title, hasBoldLabel: bold` → `label: .textual(.raw(title), isBold: bold)` for `title: String`. A string literal alone remains valid.
- `label: .text(title, isBold: bold)` → `label: .textual(.raw(title), isBold: bold)`; `Label.text` was also deprecated in v3.2.0 and removed in v4.0.0.
- `key: key, tableName: table, bundle: bundle, hasBoldLabel: bold` → `label: .textual(.localized(key, tableName: table, bundle: bundle), isBold: bold)`.
- For `description:`, `overline:`, `extraLabel:`, and `helperText:`, use `.raw(value)` for a `String` or `value.map(OUDSTextualContent.raw)` for a `String?`. For an `AttributedString` overline, use `.rich(value)`.
- Pass `description:` before `overline:` when supplying both. Slots are unchanged.

`.textual` keeps its name and `.custom` is unchanged. In switches over `Label`, remove the `.text` branch and handle textual values in `case let .textual(content, isBold)`. Use `content.rawValue` if a plain string is needed.

### Navigation link — deprecated initializers removed

The `OUDSNavigationLink(title:...)` and `OUDSNavigationLink(_ key: LocalizedStringKey, ...)` initializers deprecated in v3.3.0 are removed in v4.0.0. Use `OUDSNavigationLink(data: ...)`:

- Plain title → `data: .init(label: .textual(.raw(title), isBold: bold))`.
- Localized title → `data: .init(label: .textual(.localized(key, tableName: table, bundle: bundle), isBold: bold))`.

Move `hasBoldLabel:` to `isBold:` inside `.textual(...)` and keep `indicatorType:`, `style:`, and the destination closure on the link.

### List items — internal environment keys renamed

| v3 key | v4 key |
|---|---|
| `oudsListItemContainersAlignment` | `listItemContrainersAlignment` |
| `oudsListItemContentStyle` | `listItemContentStyle` |
| `oudsListItemRoundedMedia` | `listItemRoundedMedia` |
| `oudsListItemSize` | `listItemSize` |

These `EnvironmentValues` keys are internal. No application migration is required. Do not rename the public view modifiers, such as `.oudsListItemContainerAlignment(...)`, `.oudsListContentStyle(...)`, `.oudsListItemRoundedMedia(...)`, and `.oudsListItemSize(...)`.

### List item and PIN code input — deprecated aliases removed

| Removed in v4.0.0 | Use instead (available since v3.3.0) |
|---|---|
| `theme.listItem.colorBgBadgeSafetyArea` | `theme.listItem.colorBadgeSafetyArea` |
| `theme.pinCodeInput.sizeMinWidth` | `theme.pinCodeInput.sizeMinWidthDigitInput` |
| `theme.pinCodeInput.sizeMaxWidth` | `theme.pinCodeInput.sizeMaxWidthDigitInput` |

Update usages, custom provider declarations/overrides and tests. No action is needed if you already use the new names. Scope the width renames to PIN code input; other components still use `sizeMinWidth` and `sizeMaxWidth`.

### Switch — unified cursor size tokens

| Removed in v4.0.0 | Use instead |
|---|---|
| `theme.switch.sizeWidthCursorSelected`, `theme.switch.sizeHeightCursorSelected` | `theme.switch.sizeCursorSelected` |
| `theme.switch.sizeWidthCursorUnselected`, `theme.switch.sizeHeightCursorUnselected` | `theme.switch.sizeCursorUnselected` |

This applies to both Switch and Switch item. Update usages, custom provider declarations/overrides and tests. If the previous width and height differed, choose one size per selection state. `sizeWidthCursorSelectedPressed` and `sizeWidthCursorUnselectedPressed` are unchanged.

### Overlay color mode tokens — `onOverlayModal` → `onOverlaySurface`

| Before (v3.3.0) | After (v4.0.0) |
|---|---|
| `theme.colorModes.onOverlayModal` | `theme.colorModes.onOverlaySurface` |
| `theme.colorModes.onOverlayModalLight` | `theme.colorModes.onOverlaySurfaceLight` |
| `theme.colorModes.onOverlayModalDark` | `theme.colorModes.onOverlaySurfaceDark` |

Update usages, custom color mode provider declarations/overrides and tests. This rename only affects `theme.colorModes`.

### Semantic overlay colors — removed aliases and deprecations

| Status in v4.0.0 | Tokens in `theme.colors` |
|---|---|
| Removed | `overlayFloating`, `overlayFloatingLight`, `overlayFloatingDark` |
| Deprecated without replacement | `overlayModalSheet`, `overlayModalSheetLight`, `overlayModalSheetDark` |
| Deprecated without replacement | `overlaySticky`, `overlayStickyLight`, `overlayStickyDark` |

`overlaySticky*` was the replacement for `overlayFloating*` in v3.3.0 only. Review usages and custom provider overrides: do not recommend `overlaySticky*` as a replacement in v4.0.0. There is no recommended drop-in replacement, and `theme.colorModes.onOverlaySurface` is not a color token.

### `Tuning` — renamed properties and initializer parameters

The old names are removed in v4.0.0. Replace them in both property reads and `Tuning(...)` argument labels, then reorder the arguments you pass to match the new signature.

| Old property or argument label | v4 property or argument label |
|---|---|
| `hasRoundedTextInputs` | `hasRoundedInputs` |
| `hasRoundedAlertMessages` | `hasRoundedAlerts` |
| `hasRoundedListItems` | `hasRoundedCardItems` |

The full parameter order is `hasRoundedAlerts`, `hasRoundedButtons`, `hasRoundedCardItems`, `hasRoundedChatInputs`, `hasRoundedInputs`, `hasRoundedModals`, `hasRoundedProgressIndicators`. All default to `false`; `Tuning()` still works unchanged.

```swift
// Before
let tuning = Tuning(hasRoundedButtons: true, hasRoundedTextInputs: true, hasRoundedAlertMessages: true, hasRoundedListItems: true)
let roundsInputs = tuning.hasRoundedTextInputs

// After
let tuning = Tuning(hasRoundedAlerts: true, hasRoundedButtons: true, hasRoundedCardItems: true, hasRoundedInputs: true)
let roundsInputs = tuning.hasRoundedInputs
```

Predefined tunings: `OrangeFrance` = nothing rounded but chat input (no longer equal to `default`); `OrangeBusiness`, `Sosh` and `Wireframe` = `allRounded`; `MaxIt`, `allRounded`, `nothingRounded`, `default` unchanged.
`OrangeTheme` and `OrangeCompactTheme` default to `Tuning.OrangeFrance` (was `Tuning.default`); pass `tuning: Tuning.default` to keep the old behavior.

### OUDSColoredSurface — consolidated environment values

Several separate SwiftUI environment values previously exposed by `OUDSColoredSurface` (a flag telling the view is on a colored surface, the surface color token itself, and a monochrome flag) are consolidated into a single `oudsColoredSurfaceMode: OUDSColoredSurface.SurfaceColor?` environment value (`nil` when not on a colored surface).

A second environment value, `oudsColoredSurfaceOriginalColorScheme: ColorScheme?`, carries the `ColorScheme` as it was **before** `OUDSColoredSurface` possibly inverted it; use it to resolve a `MultipleColorSemanticToken` consistently with the color actually applied on the surface (e.g. in a card background that must visually match the enclosing colored surface).

> **⚠ Public API**: `OUDSColoredSurface.SurfaceColor` has internal-only convenience methods (`colorToken(in:)`, `useMonochrome(in:)`) used by OUDS components themselves. From outside the OUDS module, resolve the mode through `theme.colorModes` (conforms to `ColorModeMultipleSemanticTokens`) instead:
> - `theme.colorModes.toColor(from: mode)` → `MultipleColorSemanticToken`
> - `theme.colorModes.isMonochrome(mode: mode)` → `Bool`
>
> Calling the internal-only names from application code produces `error: Value of type 'OUDSColoredSurface.SurfaceColor' has no member '...'`, which can also surface as a misleading `error: Cannot infer key path type from context` on the same expression.

| Old separate environment values (removed) | New |
|---|---|
| `oudsOnColoredSurface: Bool` | `oudsColoredSurfaceMode != nil` |
| `oudsSurfaceColor: MultipleColorSemanticToken` | `theme.colorModes.toColor(from: mode)` |
| `oudsUseMonochrome: Bool` | `theme.colorModes.isMonochrome(mode: mode) ?? false` |
| — (new) | `oudsColoredSurfaceOriginalColorScheme: ColorScheme?` |

```swift
// Before
@Environment(\.oudsOnColoredSurface) private var onColoredSurface: Bool
@Environment(\.oudsSurfaceColor) private var surfaceColor: MultipleColorSemanticToken
@Environment(\.oudsUseMonochrome) private var useMonochrome: Bool

var body: some View {
    if onColoredSurface {
        // use surfaceColor, useMonochrome, ...
    }
}

// After
@Environment(\.theme) private var theme
@Environment(\.oudsColoredSurfaceMode) private var coloredSurfaceMode: OUDSColoredSurface.SurfaceColor?
@Environment(\.oudsColoredSurfaceOriginalColorScheme) private var originalColorScheme: ColorScheme?

var body: some View {
    if let coloredSurfaceMode {
        let surfaceColor = coloredSurfaceMode.colorToken(in: theme)
        let useMonochrome = coloredSurfaceMode.useMonochrome(int: theme)
        // ...
    }
}
