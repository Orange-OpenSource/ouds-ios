---
name: ouds-ios-guide-migration
description: Use when the user wants to migrate OUDS iOS code from an older version (1.0.0 or later) to another, or when deprecated or removed OUDS APIs are detected in the codebase
license: MIT
---

# Skill: ouds-ios-guide-migration

Covers breaking changes and deprecated symbols; do not describe v3.3.0 or v3.4.0 as already released.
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
| v3.2.0 → v3.3.0 (upcoming) | Medium | Semantic colors: `contentStatusInverse*` and `opacityTransparentInverse*` removed (internal to Figma); non-inverse `opacityTransparent*` unchanged; `overlayFloating*` → `overlaySticky*` with deprecated aliases. List item `colorBgBadgeSafetyArea` → `colorBadgeSafetyArea`. PIN code input `sizeMinWidth` → `sizeMinWidthDigitInput`, `sizeMaxWidth` → `sizeMaxWidthDigitInput` (deprecated aliases retained; update custom overrides). Text input `spacePaddingBlockTopHelperText` → `spacePaddingBlockHelperText`, `spacePaddingInlineTrailingAction` → `spacePaddingInlineLeadingTrailingAction` (old names deprecated in the protocol). Icon `colorContentStatusWarningInverseInternalShape` and `colorContentStatusWarningInverseExternalShape` removed; no automatic replacement. Raw font `FontRawTokens.familyMonospaceMonaco` removed, not deprecated; no automatic replacement. `OUDSNavigationLink` — `init(title:…)` and `init(_ key: LocalizedStringKey, …)` deprecated; new `init(data: OUDSListItemData, indicatorType:leading:trailing:style:destination:)` with the same content options as `OUDSNavigationListItem`. |
| v3.3.0 → v3.4.0 (upcoming) | Low | `Tuning` properties renamed (old ones deprecated, removed in v4): `hasRoundedTextInputs` → `hasRoundedInputs`, `hasRoundedAlertMessages` → `hasRoundedAlerts`, `hasRoundedListItems` → `hasRoundedCardItems` (`hasRoundedButtons` and `hasRoundedProgressIndicators` unchanged). New `hasRoundedChatInputs` and `hasRoundedModals`. `Tuning.init` labels unchanged. Predefined tunings changed: `OrangeFrance` rounds chat input (≠ `default`), `OrangeBusiness`/`Sosh`/`Wireframe` = `allRounded`. `OrangeTheme`/`OrangeCompactTheme` default tuning is now `Tuning.OrangeFrance`. `OUDSColoredSurface` — the separate `oudsOnColoredSurface` / `oudsSurfaceColor` / `oudsUseMonochrome` environment values are consolidated into a single `oudsColoredSurfaceMode: OUDSColoredSurface.SurfaceColor?` environment value, plus a new `oudsColoredSurfaceOriginalColorScheme: ColorScheme?` to resolve the color as applied before any inversion. |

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
# Token rename and removals (v3.3.0 — upcoming).
# Search consuming application sources, not the OUDS library's deprecated alias declarations.
grep -rnE \
  'colorBgBadgeSafetyArea|colorContentStatusWarningInverseInternalShape|colorContentStatusWarningInverseExternalShape' \
  --include="*.swift" .

# PIN code input width renames (v3.3.0) — exclude the new names and other components.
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

# Deprecated Tuning properties (v3.4.0) — read access; Tuning.init labels are unchanged.
grep -rnE '[.]hasRounded(TextInputs|AlertMessages|ListItems)([^[:alnum:]_:]|$)' \
  --include="*.swift" .

# Deprecated OUDSColoredSurface separate environment values (v3.4.0) — replaced by oudsColoredSurfaceMode.
grep -rnE \
  'oudsOnColoredSurface|oudsSurfaceColor|oudsUseMonochrome' \
  --include="*.swift" .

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
