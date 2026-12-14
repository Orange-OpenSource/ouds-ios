# Migration Guide

- [v3.3.0 → v4.0.0](#v330--v400)
- [v3.2.0 → v3.3.0](#v320--v330)
- [v3.0.0 → v3.2.0](#v300--v320)
- [v2.3.0 → v3.0.0](#v230--v300)
- [v2.2.0 → v2.3.0](#v220--v230)
- [v2.0.0 → v2.2.0](#v200--v220)
- [v1.4.0 → v2.0.0](#v140--v200)
- [v1.3.0 → v1.4.0](#v130--v140)
- [v1.2.0 → v1.3.0](#v120--v130)
- [v1.1.0 → v1.2.0](#v110--v120)
- [v1.0.0 → v1.1.0](#v100--v110)
- [Support](#support)

## v3.3.0 → v4.0.0

### Overview

It removes deprecated initializers for `OUDSAlertMessage`, `OUDSBulletList.Item`, `OUDSCheckboxItem`, `OUDSCheckboxItemIndeterminate`, `OUDSListItemData`, `OUDSNavigationLink`, `OUDSPasswordInput`, `OUDSPinCodeInput`, `OUDSRadioItem`, `OUDSSwitchItem`, and `OUDSTextInput`, along with deprecated list item, PIN code input, and text input token names. It also unifies the error cases on `OUDSPinCodeInput.Status`, `OUDSTextArea.Status`, and `OUDSTextInput.Status`, consolidates switch cursor sizes and colored surface environment keys, updates overlay tokens, and changes defaults for `Tuning`, typography, tags, PIN code input, badges, alert messages, skeletons, and bullet lists.

### Typography — new default values

These defaults apply to both the `String` and `LocalizedStringKey` initializers:

| Component | Parameter | Default in v3.3.0 | Default in v4.0.0 |
|---|---|---|---|
| `OUDSHeading` | `hasMarker` | `false` | `true` |
| `OUDSLabel` | `size` | `.medium` | `.xLarge` |
| `OUDSBody` | `size` | `.medium` | `.large` |

Existing calls still compile, but their appearance may change if they omit these arguments. The heading size still defaults to `.large`, and the marker only appears for `.large` headings in themes that support it. The `OUDSHeading` initializers that take `coloredText:` remain unchanged.

To keep the v3.3 appearance, pass the previous defaults explicitly:

```swift
// v3.3 — implicit defaults
OUDSHeading(text: "Title")
OUDSLabel(text: "Label")
OUDSBody(text: "Body text")

// v4 — preserve the v3.3 appearance
OUDSHeading(text: "Title", hasMarker: false)
OUDSLabel(text: "Label", size: .medium)
OUDSBody(text: "Body text", size: .medium)
```

### Tag — muted appearance by default

`OUDSTag` now defaults to `appearance: .muted` instead of `.emphasized` for both `String` and `LocalizedStringKey` labels. Existing calls that omit `appearance:` still compile, but their appearance changes. Pass `.emphasized` explicitly to keep the v3.3 appearance:

```swift
// v3.3 — implicit .emphasized
OUDSTag(label: "Label")

// v4 — preserve the v3.3 appearance
OUDSTag(label: "Label", appearance: .emphasized)
```

Loading tags (`loadingLabel:` and `loadingKey:`) are unchanged and still use `.emphasized`.

### PIN code input — four characters by default

`OUDSPinCodeInput` now defaults to `length: .four` instead of `.six`. Calls to the remaining initializer that omit `length:` now expect four characters. If your app still expects a six-character code, pass `length: .six` explicitly:

```swift
// v3.3 — implicit .six
OUDSPinCodeInput($pinCode)

// v4 — keep the six-character input
OUDSPinCodeInput($pinCode, length: .six)
```

### PIN code input — deprecated initializers removed and error status unified

v4.0.0 removes the three `OUDSPinCodeInput` initializers deprecated in [v3.2.0](#v300--v320). The remaining initializer takes `helperText: OUDSTextualContent?`.

| v3 argument | v4 argument |
|---|---|
| `helperText: message` (`message: String`) | `helperText: .raw(message)` |
| `helperText: message` (`message: String?`) | `helperText: message.map(OUDSTextualContent.raw)` |
| `helperText: message` (`message: AttributedString`) | `helperText: .rich(message)` |
| `helperText: key, tableName: table, bundle: bundle` (`key: LocalizedStringKey`) | `helperText: .localized(key, tableName: table, bundle: bundle)` |
| A string literal, `nil`, or omitted `helperText:` | Unchanged |

The removed initializers defaulted to six characters. If an affected call still needs six characters, pass `length: .six` explicitly.

`OUDSPinCodeInput.Status` now has only `.enabled` and `.error(message: OUDSTextualContent)`. The older `String` and `AttributedString` error cases are removed, and `.textualError(message:)` is renamed `.error(message:)`.

| v3 status | v4 status |
|---|---|
| `.enabled` | Unchanged |
| `.error(message: "Invalid code")` | Unchanged: the literal becomes `OUDSTextualContent` |
| `.error(message: message)` (`message: String`) | `.error(message: .raw(message))` |
| `.richError(message: message)` (`message: AttributedString`) | `.error(message: .rich(message))` |
| `.textualError(message: content)` | `.error(message: content)` |

Update switches over `Status` to handle `.enabled` and `.error(message:)`. The error payload is now `OUDSTextualContent` regardless of its format.

### Standard and icon badges — extra small by default

`OUDSBadgeStandard` and `OUDSBadgeIcon` now default to `size: .extraSmall` instead of `.medium`, for both `String` and `LocalizedStringKey` accessibility labels. Calls that omit `size:` still compile, but display a smaller badge. Pass `size: .medium` explicitly to keep the v3.3 appearance:

```swift
// v3.3 — implicit .medium
OUDSBadgeStandard(accessibilityLabel: "New")
OUDSBadgeIcon(status: .info, accessibilityLabel: "Information")

// v4 — keep the medium size
OUDSBadgeStandard(accessibilityLabel: "New", size: .medium)
OUDSBadgeIcon(status: .info, accessibilityLabel: "Information", size: .medium)
```

`OUDSBadgeCount` is unchanged and still defaults to `.medium`.

### Alert message — neutral status by default

`OUDSAlertMessage` now defaults to `status: .neutral(image: nil)` instead of `.positive`, for both `String` and `LocalizedStringKey` labels. Calls that omit `status:` still compile, but display a neutral alert without an icon. Pass `status: .positive` explicitly to keep the v3.3 appearance:

```swift
// v3.3 — implicit .positive
OUDSAlertMessage(label: "Changes saved")

// v4 — keep the positive status
OUDSAlertMessage(label: "Changes saved", status: .positive)
```

### Alert message — deprecated description and bullet list initializers removed

v4.0.0 removes the eight `OUDSAlertMessage` initializers deprecated in [v3.2.0](#v300--v320). The two remaining initializers, for plain and localized labels, take `description: OUDSTextualContent?` and `bulletList: [OUDSTextualContent]`.

| v3 argument | v4 argument |
|---|---|
| `description: details` (`details: String`) | `description: .raw(details)` |
| `description: details` (`details: String?`) | `description: details.map(OUDSTextualContent.raw)` |
| `description: details` (`details: AttributedString`) | `description: .rich(details)` |
| `bulletList: items` (`items: [String]`) | `bulletList: items.map(OUDSTextualContent.raw)` |
| `bulletList: items` (`items: [AttributedString]`) | `bulletList: items.map(OUDSTextualContent.rich)` |

String literals such as `description: "Details"` and `bulletList: ["A", "B"]` still work unchanged with either label initializer. Omitted arguments, `description: nil`, and `bulletList: []` are unchanged. This removal does not change `status:`; see the separate default change above.

### Skeleton — vertical padding by default

Both `OUDSSkeleton` initializers now default to `securityMargin: true` instead of `false`. Calls that omit `securityMargin:` still compile, but add vertical padding when the skeleton is visible. Pass `securityMargin: false` explicitly to keep the v3.3 layout:

```swift
// v3.3 — implicit false
OUDSSkeleton()
OUDSSkeleton(cornerRadius: 8)

// v4 — keep the layout without vertical padding
OUDSSkeleton(securityMargin: false)
OUDSSkeleton(securityMargin: false, cornerRadius: 8)
```

The `.skeleton(...)` view modifiers are unchanged and still default to `securityMargin: false`.

### Bullet list — brand-colored bullets by default

For `OUDSBulletList`, `.unordered` now defaults to `isBranded: true` instead of `false`. This also applies when `type:` is omitted and when a nested list explicitly uses `.unordered` without `isBranded:`. Existing calls still compile, but unordered bullets use the brand color by default. To keep the v3.3 appearance, pass `isBranded: false` explicitly:

```swift
// v3.3 — implicit unbranded bullets
OUDSBulletList {
    OUDSBulletList.Item("Item")
}

// v4 — keep unbranded bullets
OUDSBulletList(type: .unordered(isBranded: false)) {
    OUDSBulletList.Item("Item")
}
```

For an explicit nested override, use `subListType: .unordered(isBranded: false)`. Ordered lists are unaffected.

### Bullet list item — deprecated initializers removed

v4.0.0 removes the three `OUDSBulletList.Item` initializers that took a `String`, an `AttributedString`, or a `LocalizedStringKey` directly. They were deprecated in [v3.2.0](#v300--v320), which introduced the unified initializer taking `OUDSTextualContent`.

| v3 call | v4 replacement |
|---|---|
| `OUDSBulletList.Item(text)` (`text: String`) | `OUDSBulletList.Item(.raw(text))` |
| `OUDSBulletList.Item(attributedText)` (`attributedText: AttributedString`) | `OUDSBulletList.Item(.rich(attributedText))` |
| `OUDSBulletList.Item(key, tableName: table, bundle: bundle)` (`key: LocalizedStringKey`) | `OUDSBulletList.Item(.localized(key, tableName: table, bundle: bundle))` |

String literals such as `OUDSBulletList.Item("Label")` still work unchanged. The sublist arguments and trailing builder are unchanged; move only `tableName:` and `bundle:` into `.localized(...)` when migrating a localized item.

### Checkbox items — deprecated error text initializers removed

v4.0.0 removes the error-text overloads deprecated in [v3.2.0](#v300--v320): four on `OUDSCheckboxItem` (`String?` or `AttributedString` error text) and two on `OUDSCheckboxItemIndeterminate` (`String?` only). For both components, the remaining initializers for plain and localized labels take `errorText: OUDSTextualContent?`.

| v3 argument | v4 argument |
|---|---|
| `errorText: message` (`message: String`) | `errorText: .raw(message)` |
| `errorText: message` (`message: String?`) | `errorText: message.map(OUDSTextualContent.raw)` |
| `errorText: message` (`message: AttributedString`, `OUDSCheckboxItem` only) | `errorText: .rich(message)` |
| A string literal, `nil`, or omitted `errorText:` | Unchanged |

### Radio and switch items — deprecated error text initializers removed

v4.0.0 removes four initializers each from `OUDSRadioItem` and `OUDSSwitchItem`. These overloads were deprecated in [v3.2.0](#v300--v320) and accepted `String?` or `AttributedString` as `errorText:`. For both components, the remaining initializers for plain and localized labels take `errorText: OUDSTextualContent?`.

| v3 argument | v4 argument |
|---|---|
| `errorText: message` (`message: String`) | `errorText: .raw(message)` |
| `errorText: message` (`message: String?`) | `errorText: message.map(OUDSTextualContent.raw)` |
| `errorText: message` (`message: AttributedString`) | `errorText: .rich(message)` |
| A string literal, `nil`, or omitted `errorText:` | Unchanged |

### Password and text inputs — deprecated helper text initializers removed

v4.0.0 removes four initializers each from `OUDSPasswordInput` and `OUDSTextInput`. These overloads were deprecated in [v3.2.0](#v300--v320) and accepted `String?` or `AttributedString` as `helperText:`. For both components, the remaining initializers for plain and localized labels take `helperText: OUDSTextualContent?`.

| v3 argument | v4 argument |
|---|---|
| `helperText: message` (`message: String`) | `helperText: .raw(message)` |
| `helperText: message` (`message: String?`) | `helperText: message.map(OUDSTextualContent.raw)` |
| `helperText: message` (`message: AttributedString`) | `helperText: .rich(message)` |
| A string literal, `nil`, or omitted `helperText:` | Unchanged |

For `status:`, see the separate error status changes below.

### Text area, text input, and password input — error status unified

v4.0.0 removes the `.error(message: String)` and `.richError(message: AttributedString)` cases from both `OUDSTextArea.Status` and `OUDSTextInput.Status`. These cases were deprecated in [v3.2.0](#v300--v320). The former `.textualError(message:)` case is now `.error(message: OUDSTextualContent)`. This also applies to `OUDSPasswordInput`, which uses `OUDSTextInput.Status`.

| v3 status | v4 status |
|---|---|
| `.error(message: "Invalid input")` | Unchanged: the literal becomes `OUDSTextualContent` |
| `.error(message: message)` (`message: String`) | `.error(message: .raw(message))` |
| `.richError(message: message)` (`message: AttributedString`) | `.error(message: .rich(message))` |
| `.textualError(message: content)` | `.error(message: content)` |

In switches over either status type, replace the former error branches with one `case let .error(message)` branch. Its payload is now `OUDSTextualContent`. The `.enabled`, `.loading`, `.readOnly`, and `.disabled` cases are unchanged.

### Text area — deprecated helper text cases removed

v4.0.0 removes `OUDSTextArea.HelperText.plain(String)` and `.rich(AttributedString)`, deprecated in [v3.2.0](#v300--v320). Use `.textual(OUDSTextualContent)` for plain, localized, or rich helper text.

| v3 argument | v4 argument |
|---|---|
| `helperText: .plain("Message")` | `helperText: .textual("Message")` |
| `helperText: .plain(message)` (`message: String`) | `helperText: .textual(.raw(message))` |
| `helperText: .rich(message)` (`message: AttributedString`) | `helperText: .textual(.rich(message))` |

In switches over `HelperText`, consolidate the former `.plain`, `.rich`, and `.textual` branches into `case let .textual(content)`. The `.charactersMaxCount(UInt16)` case is unchanged.

### List item data — deprecated initializers and `Label.text` removed

v4.0.0 removes the six `OUDSListItemData` initializers deprecated in [v3.2.0](#v300--v320). Use `init(label: Label, ...)` for a textual label or `init(label: some View, accessibilityLabel: ..., ...)` for a custom view.

| v3 arguments | v4 arguments |
|---|---|
| `label: title, hasBoldLabel: bold` (`title: String`) | `label: .textual(.raw(title), isBold: bold)` |
| `label: .text(title, isBold: bold)` (`title: String`) | `label: .textual(.raw(title), isBold: bold)` |
| `key: key, tableName: table, bundle: bundle, hasBoldLabel: bold` | `label: .textual(.localized(key, tableName: table, bundle: bundle), isBold: bold)` |
| `label: view, accessibilityLabel: label` | Keep both arguments and migrate the text fields as needed |
| `overline: styledOverline` (`styledOverline: AttributedString`) | `overline: .rich(styledOverline)` |

`description:`, `overline:`, `extraLabel:`, and `helperText:` now accept `OUDSTextualContent?`: use `.raw(value)` for a `String` or `value.map(OUDSTextualContent.raw)` for a `String?`. A string literal can still be passed directly, including as `label:` when no bold flag is needed. If both `description:` and `overline:` are supplied, pass `description:` first. `textSlot:` and `bottomSlot:` are unchanged.

`OUDSListItemData.Label.text`, also deprecated in v3.2.0, is removed in v4.0.0. `.textual` keeps its name, and `.custom` is unchanged. In a `switch` over `Label`, remove the `.text` branch and handle all textual formats in `case let .textual(content, isBold)`; use `content.rawValue` if a plain string is needed.

### Navigation link — deprecated title and localized-key initializers removed

v4.0.0 removes the two `OUDSNavigationLink` initializers deprecated in [v3.3.0](#v320--v330): `init(title:...)` and `init(_ key: LocalizedStringKey, ...)`. Use `init(data:...)` with a textual label. Move `hasBoldLabel:` into the label's `isBold:` and move localization options into `.localized(...)`. Keep `indicatorType:`, `style:`, and the destination closure on the link.

```swift
// Before (v3.3)
OUDSNavigationLink(title: title, hasBoldLabel: true, indicatorType: .previous) { DetailsView() }
OUDSNavigationLink(key, tableName: table, bundle: bundle, style: style) { DetailsView() }

// After (v4)
OUDSNavigationLink(data: .init(label: .textual(.raw(title), isBold: true)), indicatorType: .previous) { DetailsView() }
OUDSNavigationLink(data: .init(label: .textual(.localized(key, tableName: table, bundle: bundle))), style: style) { DetailsView() }
```

### List items — internal environment keys renamed

| v3 key | v4 key |
|---|---|
| `oudsListItemContainersAlignment` | `listItemContrainersAlignment` |
| `oudsListItemContentStyle` | `listItemContentStyle` |
| `oudsListItemRoundedMedia` | `listItemRoundedMedia` |
| `oudsListItemSize` | `listItemSize` |

These are internal `EnvironmentValues` keys. No application changes are required: the public view modifiers, including `.oudsListItemContainerAlignment(...)`, `.oudsListContentStyle(...)`, `.oudsListItemRoundedMedia(...)`, and `.oudsListItemSize(...)`, keep their names.

### List item, PIN code input, and text input tokens — deprecated names removed

The following tokens were renamed in [v3.3.0](#v320--v330). The deprecated names are removed in v4.0.0. If you already use the new names, no change is needed.

| Removed in v4.0.0 | Use instead |
|---|---|
| `theme.listItem.colorBgBadgeSafetyArea` | `theme.listItem.colorBadgeSafetyArea` |
| `theme.pinCodeInput.sizeMinWidth` | `theme.pinCodeInput.sizeMinWidthDigitInput` |
| `theme.pinCodeInput.sizeMaxWidth` | `theme.pinCodeInput.sizeMaxWidthDigitInput` |
| `theme.textInput.spacePaddingBlockTopHelperText` | `theme.textInput.spacePaddingBlockHelperText` |
| `theme.textInput.spacePaddingInlineTrailingAction` | `theme.textInput.spacePaddingInlineLeadingTrailingAction` |

**Required action**: Update usages, custom provider declarations and overrides, and associated tests. Scope the renames to the namespaces shown: other components still use some of the old names.

### Switch — unified cursor size tokens

The switch and switch item use the `theme.switch` namespace. The old width and height tokens are removed and replaced by one size token per selection state:

| Removed in v4.0.0 | Use instead |
|---|---|
| `sizeWidthCursorSelected`, `sizeHeightCursorSelected` | `sizeCursorSelected` |
| `sizeWidthCursorUnselected`, `sizeHeightCursorUnselected` | `sizeCursorUnselected` |

**Required action**: Update usages, custom provider declarations and overrides, and associated tests. If you previously used different values for width and height, choose a single size per selection state. `sizeWidthCursorSelectedPressed` and `sizeWidthCursorUnselectedPressed` are unchanged.

### Overlay color mode tokens — `onOverlayModal` → `onOverlaySurface`

| Before (v3.3.0) | After (v4.0.0) |
|---|---|
| `theme.colorModes.onOverlayModal` | `theme.colorModes.onOverlaySurface` |
| `theme.colorModes.onOverlayModalLight` | `theme.colorModes.onOverlaySurfaceLight` |
| `theme.colorModes.onOverlayModalDark` | `theme.colorModes.onOverlaySurfaceDark` |

**Required action**: Update usages, custom color mode provider declarations and overrides, and associated tests. This rename only affects `theme.colorModes`; see below for the separate changes to `theme.colors`.

### Semantic overlay colors — removed aliases and deprecations

| Status in v4.0.0 | Tokens in `theme.colors` |
|---|---|
| Removed | `overlayFloating`, `overlayFloatingLight`, `overlayFloatingDark` |
| Deprecated without replacement | `overlayModalSheet`, `overlayModalSheetLight`, `overlayModalSheetDark` |
| Deprecated without replacement | `overlaySticky`, `overlayStickyLight`, `overlayStickyDark` |

In v3.3.0, `overlayFloating*` remained available as deprecated aliases for `overlaySticky*`. In v4.0.0, the aliases are removed and `overlaySticky*` is itself deprecated. Review existing usages and custom provider overrides: there is no recommended drop-in replacement. `theme.colorModes.onOverlaySurface` is a color mode, not a replacement color token.

### `Tuning` — renamed properties and initializer parameters

The three old property names are removed in v4.0.0. Apply the same renames to property reads and to argument labels in `Tuning(...)` calls. Pass the arguments you provide in the new declaration order; Swift requires that order even when other arguments are omitted.

| Old property or argument label | v4 property or argument label |
|---|---|
| `hasRoundedTextInputs` | `hasRoundedInputs` |
| `hasRoundedAlertMessages` | `hasRoundedAlerts` |
| `hasRoundedListItems` | `hasRoundedCardItems` |

The full v4 parameter order is `hasRoundedAlerts`, `hasRoundedButtons`, `hasRoundedCardItems`, `hasRoundedChatInputs`, `hasRoundedInputs`, `hasRoundedModals`, `hasRoundedProgressIndicators`. Every parameter still defaults to `false`, so `Tuning()` is unchanged.

`hasRoundedCardItems` controls corners on `OUDSCard`, `OUDSActionCard`, and list items using a card style. `hasRoundedButtons` does not control action card corners.

```swift
// Before
let tuning = Tuning(hasRoundedButtons: true,
                    hasRoundedTextInputs: true,
                    hasRoundedAlertMessages: true,
                    hasRoundedListItems: true)
let roundsInputs = tuning.hasRoundedTextInputs

// After
let tuning = Tuning(hasRoundedAlerts: true,
                    hasRoundedButtons: true,
                    hasRoundedCardItems: true,
                    hasRoundedInputs: true)
let roundsInputs = tuning.hasRoundedInputs
```

### Predefined tunings — changed values

| Tuning | Before | Now |
|---|---|---|
| `Tuning.OrangeFrance` | nothing rounded (`== Tuning.default`) | nothing rounded but chat input (`!= Tuning.default`) |
| `Tuning.OrangeBusiness` | only text inputs rounded | everything rounded (`allRounded`) |
| `Tuning.Sosh` | square buttons, inputs and list items | everything rounded (`allRounded`) |
| `Tuning.Wireframe` | square buttons, inputs and list items | everything rounded (`allRounded`) |
| `Tuning.MaxIt`, `allRounded`, `nothingRounded`, `default` | — | unchanged (new properties follow the same values) |

### Default tuning of Orange themes

`OrangeTheme` and `OrangeCompactTheme` now use `Tuning.OrangeFrance` by default instead of `Tuning.default`.
Pass `tuning: Tuning.default` explicitly to keep the previous behavior.

### `OUDSColoredSurface` — consolidated environment values

The three public environment keys `oudsOnColoredSurface`, `oudsSurfaceColor`, and `oudsUseMonochrome` are removed in v4.0.0. Use the public `coloredSurfaceMode` key instead. It contains an `OUDSColoredSurface.SurfaceColor?` (`nil` outside a colored surface). When it is present, the public helpers `mode.colorToken(in: theme)` and `mode.useMonochrome(in: theme)` give you the surface color token and monochrome flag.

The public `coloredSurfaceOriginalColorScheme: ColorScheme?` key holds the scheme before the enclosing surface applied its own scheme. Use it when you need the exact light/dark variant painted by that surface. Use the current `colorScheme` for content that should follow the surface's scheme.

**Required action**: Update custom views that read the removed keys. If you only use `OUDSColoredSurface(color:content:)` or `.coloredSurface(_:)`, those signatures are unchanged; check the separate overlay color mode rename above if you pass `onOverlayModal`.

**Before**:
```swift
@Environment(\.oudsOnColoredSurface) private var onColoredSurface: Bool
@Environment(\.oudsSurfaceColor) private var surfaceColor: MultipleColorSemanticToken
@Environment(\.oudsUseMonochrome) private var useMonochrome: Bool

var body: some View {
    if onColoredSurface {
        Text(useMonochrome ? "Monochrome" : "Color")
            .background(surfaceColor)
    } else {
        Text("No colored surface")
    }
}
```

**After** (inside a SwiftUI view that imports `OUDSSwiftUI`):
```swift
@Environment(\.theme) private var theme
@Environment(\.coloredSurfaceMode) private var surfaceMode
@Environment(\.coloredSurfaceOriginalColorScheme) private var originalColorScheme

var body: some View {
    if let surfaceMode, let originalColorScheme {
        let surfaceColor = surfaceMode.colorToken(in: theme).color(for: originalColorScheme)
        let useMonochrome = surfaceMode.useMonochrome(in: theme)
        Text(useMonochrome ? "Monochrome" : "Color")
            .background(surfaceColor)
    } else {
        Text("No colored surface")
    }
}
```

### New in v4.0.0 — cards

`OUDSCard` is a non-interactive container that can hold independent controls. Use `OUDSActionCard` when the entire card performs one action; providing a loader disables that action until loading ends. These are new components, not mandatory replacements for existing list items. See the [Content Display usage skill](skills/ouds-ios-components-content-display/SKILL.md#cards-since-ouds-400) for examples.

### Compatibility

- **Source compatibility**: No. Deprecated APIs and public environment keys were removed, and some defaults changed even for code that still compiles.

## v3.2.0 → v3.3.0

### Overview

The version 3.3.0 embeds tokens library v2.8.0 with several changes.

### List item token — `colorBgBadgeSafetyArea` → `colorBadgeSafetyArea`

| Before (v3.2 — deprecated in v3.3) | After (v3.3) |
|---|---|
| `theme.listItem.colorBgBadgeSafetyArea` | `theme.listItem.colorBadgeSafetyArea` |

```swift
// Before (v3.2)
theme.listItem.colorBgBadgeSafetyArea

// After (v3.3)
theme.listItem.colorBadgeSafetyArea
```

The former token remains available as a deprecated alias forwarding to `colorBadgeSafetyArea`.
Update call sites and custom providers, including overrides: components now use the new token,
so overriding only the deprecated property no longer customizes the value used by those components.

**Required action**: Rename `colorBgBadgeSafetyArea` to `colorBadgeSafetyArea`

### PIN code input tokens — digit input width names

| Before (v3.2 — deprecated in v3.3) | After (v3.3) |
|---|---|
| `theme.pinCodeInput.sizeMinWidth` | `theme.pinCodeInput.sizeMinWidthDigitInput` |
| `theme.pinCodeInput.sizeMaxWidth` | `theme.pinCodeInput.sizeMaxWidthDigitInput` |

```swift
// Before (v3.2)
theme.pinCodeInput.sizeMinWidth
theme.pinCodeInput.sizeMaxWidth

// After (v3.3)
theme.pinCodeInput.sizeMinWidthDigitInput
theme.pinCodeInput.sizeMaxWidthDigitInput
```

The former names remain available as deprecated aliases forwarding to the new tokens.

**Required action**: Rename these tokens in PIN code input usages, custom provider declarations,
overrides and associated tests. Components now read the new tokens, so custom providers must
override the new properties to customize their rendering. Do not rename `sizeMinWidth` or
`sizeMaxWidth` globally: other components can still use those names.

### Text input tokens — helper text and action spacing names

| Before (v3.2 — deprecated in v3.3) | After (v3.3) |
|---|---|
| `theme.textInput.spacePaddingBlockTopHelperText` | `theme.textInput.spacePaddingBlockHelperText` |
| `theme.textInput.spacePaddingInlineTrailingAction` | `theme.textInput.spacePaddingInlineLeadingTrailingAction` |

```swift
// Before (v3.2)
theme.textInput.spacePaddingBlockTopHelperText
theme.textInput.spacePaddingInlineTrailingAction

// After (v3.3)
theme.textInput.spacePaddingBlockHelperText
theme.textInput.spacePaddingInlineLeadingTrailingAction
```

The former names are deprecated in `TextInputComponentTokens` in v3.3.0 and removed in v4.0.0.

**Required action**: Rename these tokens in text input usages, custom provider declarations,
overrides and associated tests. Components now read the new tokens, so custom providers must
override the new properties to customize their rendering. Scope these renames to text input
tokens rather than replacing similarly named properties of other components.

### Semantic color tokens — `overlayFloating*` → `overlaySticky*`

| Before (v3.2 — deprecated in v3.3) | After (v3.3) |
|---|---|
| `theme.colors.overlayFloating` | `theme.colors.overlaySticky` |
| `theme.colors.overlayFloatingLight` | `theme.colors.overlayStickyLight` |
| `theme.colors.overlayFloatingDark` | `theme.colors.overlayStickyDark` |

```swift
// Before (v3.2)
theme.colors.overlayFloating
theme.colors.overlayFloatingLight
theme.colors.overlayFloatingDark

// After (v3.3)
theme.colors.overlaySticky
theme.colors.overlayStickyLight
theme.colors.overlayStickyDark
```

The former names remain available as deprecated aliases forwarding to the new tokens in all four themes.
`overlaySticky` combines `overlayStickyLight` and `overlayStickyDark` without changing the theme's values.

**Required action**: Rename usages, custom color provider overrides and associated tests.
Custom implementations of `ColorSemanticTokens` and `ColorMultipleSemanticTokens` must implement
the new requirements. Override the new names to customize the values consumed by updated code;
overriding only a deprecated alias does not customize the new token.

### Removed semantic color tokens — inverse status and transparent inverse

The following semantic tokens are now internal to Figma and have been removed from the Swift protocols:

- `contentStatusInversePositiveLight` and `contentStatusInversePositiveDark`
- `contentStatusInverseInfoLight` and `contentStatusInverseInfoDark`
- `contentStatusInverseWarningLight` and `contentStatusInverseWarningDark`
- `contentStatusInverseNegativeLight` and `contentStatusInverseNegativeDark`
- `opacityTransparentInverseLight` and `opacityTransparentInverseDark`
- `opacityTransparentInverse` (the light/dark composite token)

**Required action**: Remove their usages, declarations and overrides from custom color providers,
and adapt associated tests. There is no automatic replacement: review the visual context before
choosing another supported token. Internal to Figma does not mean these tokens remain accessible
through a Swift `internal` API.

**Unchanged**: `opacityTransparent`, `opacityTransparentLight` and `opacityTransparentDark`
remain available. Do not remove or rename these non-inverse tokens.

To detect the removed families and deprecated overlay names in application sources, including
custom provider declarations:

```bash
grep -rnE \
  'contentStatusInverse|opacityTransparentInverse|overlayFloating' \
  --include="*.swift" .
```

### Removed icon tokens — inverse warning shapes

The following tokens have been removed from `IconComponentTokens` and are now internal to Figma.
- `theme.icon.colorContentStatusWarningInverseInternalShape`
- `theme.icon.colorContentStatusWarningInverseExternalShape`

**Required action**: Remove them.

### Removed raw font token — `familyMonospaceMonaco`

`FontRawTokens.familyMonospaceMonaco` has been **removed**, not deprecated, in v3.3.0
(tokens library v2.8.0).

There is no automatic replacement. Choose a remaining font family according to your needs;
do not assume that Menlo or another font is an equivalent replacement for Monaco.

### `OUDSNavigationLink` — unified initializer

> The two deprecated initializer overloads described below were removed in [v4.0.0](#v330--v400).

`OUDSNavigationLink` now accepts the same content as `OUDSNavigationListItem`: an `OUDSListItemData`
(label, description, overline, extra label, helper text, slots) and optional `leading` / `trailing` elements.
The two former initializers (`title: String` and `LocalizedStringKey`) are **deprecated**; they forward to the new one,
so existing call sites keep working and only emit a warning.

| Before (v3.2 — deprecated in v3.3) | After (v3.3) |
|---|---|
| `OUDSNavigationLink(title: "T") { … }` | `OUDSNavigationLink(data: .init(label: .textual("T"))) { … }` |
| `OUDSNavigationLink(title: "T", hasBoldLabel: true) { … }` | `OUDSNavigationLink(data: .init(label: .textual("T", isBold: true))) { … }` |
| `OUDSNavigationLink("key", tableName:, bundle:) { … }` | `OUDSNavigationLink(data: .init(label: .textual(.localized("key", tableName:, bundle:)))) { … }` |

```swift
// Before (v3.2)
OUDSNavigationLink(title: "Profile", indicatorType: .next) {
    MyProfileView()
}

// After (v3.3)
OUDSNavigationLink(
    data: OUDSListItemData(label: .textual("Profile"), description: "View your profile"),
    leading: .avatar(OUDSListItemAvatar(type: .icon, size: .medium)),
    trailing: .text(.labelMuted("Details"))
) {
    MyProfileView()
}
```

The navigation title of the destination is the label of `data`.
With `indicatorType: .previous`, the `leading` element is ignored.

**Required action**: Replace `OUDSNavigationLink(title:…)` and `OUDSNavigationLink(_ key:…)` by `OUDSNavigationLink(data:…)`

### Compatibility

- **Backward Compatibility**: Yes

## v3.0.0 → v3.2.0

### Overview

The ``OUDSListItemData`` API has been reorganized so that **every textual field**
(`label`, `description`, `overline`, `extraLabel`, `helperText`) can accept **a raw `String`,
a localized string or a styled `AttributedString`**, instead of only the `overline`.

The six former initializers (one per combination of label type × overline type) are now
deprecated and replaced by two unified initializers. The `OUDSListItemData.Label.text` case is
deprecated in favor of the new `.textual` case.

> The six deprecated initializer overloads and `Label.text` were removed in [v4.0.0](#v330--v400). `Label.textual` keeps its name.

The `OUDSBulletList.Item` and `OUDSAlertMessage` initializers follow the same logic: the `String`, `AttributedString`
(and `LocalizedStringKey` for the bullet list item) initializers are deprecated and replaced by initializers taking `OUDSTextualContent`.

### Before You Begin

#### Prerequisites

- Use version 3.0.0 or later.

### Public `OUDSTextualContent` type

The previously-internal `OUDSTextualContent` enum is now **public** and `@frozen`. It represents
a textual value that can be a raw `String`, a localized string or a styled `AttributedString`:

```swift
@frozen
public enum OUDSTextualContent: @unchecked Sendable, ExpressibleByStringLiteral {
    case raw(String)
    case localized(_: LocalizedStringKey, tableName: String? = nil, bundle: Bundle = .main)
    case rich(AttributedString)
}
```

Thanks to the `ExpressibleByStringLiteral` conformance, a string literal is implicitly
converted to `.raw(…)`, so plain-text call sites stay concise.

### New `.textual` case on `OUDSListItemData.Label`

```swift
public enum Label: ExpressibleByStringLiteral {
    @available(*, deprecated) case text(_: String, isBold: Bool = false)
    case textual(_: OUDSTextualContent, isBold: Bool = false)   // new in v3.2.0
    case custom(_ view: AnyView, accessibilityLabel: String)
}
```

`Label` also conforms to `ExpressibleByStringLiteral`: a string literal converts to
`.textual(.raw(literal), isBold: false)`. A styled label is `.textual(.rich(myAttributedString))`
and a localized one is `.textual(.localized("key"))`.

### New unified initializers

```swift
// Replaces the initializers with `label: String` / `key: LocalizedStringKey`
public init(
    label: Label,
    description: OUDSTextualContent? = nil,
    overline: OUDSTextualContent? = nil,
    extraLabel: OUDSTextualContent? = nil,
    helperText: OUDSTextualContent? = nil,
    textSlot: Slot? = nil,
    bottomSlot: Slot? = nil)

// Replaces the initializers with `label: some View`
public init(
    label: some View,
    accessibilityLabel: String,
    description: OUDSTextualContent? = nil,
    overline: OUDSTextualContent? = nil,
    extraLabel: OUDSTextualContent? = nil,
    helperText: OUDSTextualContent? = nil,
    textSlot: Slot? = nil,
    bottomSlot: Slot? = nil)
```

### Migration

**Impact**: Low — all existing call sites keep working; only deprecation warnings appear.

| Before (v3.0 — deprecated) | After (v3.2) |
|---|---|
| `OUDSListItemData(label: "Foo")` | `OUDSListItemData(label: .textual("Foo"))` |
| `OUDSListItemData(label: "Foo", hasBoldLabel: true)` | `OUDSListItemData(label: .textual("Foo", isBold: true))` |
| `OUDSListItemData(label: "Foo", description: "Bar", overline: "Over")` | unchanged (`description` and `overline` are now `OUDSTextualContent`) |
| `OUDSListItemData(label: "Foo", overline: myAttr)` | `OUDSListItemData(label: "Foo", overline: .rich(myAttr))` |
| `OUDSListItemData(label: myView, accessibilityLabel: "Foo")` | unchanged |
| `OUDSListItemData(key: "foo.label")` | `OUDSListItemData(label: .textual(.localized("foo.label")))` |
| `.text("Foo", isBold: true)` (on `Label`) | `.textual("Foo", isBold: true)` |

**New capability** — any textual field can now be styled or localized:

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

**Required Action**:
- Replace `OUDSListItemData(label: "Foo")` (a label alone, or with only `textSlot` / `bottomSlot`) with `OUDSListItemData(label: .textual("Foo"))`,
  see the note below.
- Replace `hasBoldLabel: true` with `.textual("Foo", isBold: true)`.
- Replace `key: LocalizedStringKey` with `.textual(.localized(key, tableName:, bundle:))`.
- Replace `overline: myAttributedString` with `overline: .rich(myAttributedString)` and
  move the `overline:` parameter to its canonical position (after `description:` in the new
  init order).
- Replace any `Label.text(…)` usage with `.textual(…)`.

> **Note on overload resolution**: the new initializers reuse the `label:` argument label of the deprecated ones, and
> `Label` as well as `AttributedString` are expressible by a string literal. As a consequence, two call forms may select a deprecated
> initializer and emit a deprecation warning, even if the intent is the new API:
> - a bare literal label with no textual field, for example `OUDSListItemData(label: "Foo")` or with only `textSlot` / `bottomSlot`.
>   Write `label: .textual("Foo")` instead;
> - a custom view label with a literal `overline`, for example `OUDSListItemData(label: myView, accessibilityLabel: "Foo", overline: "Over")`.
>   Write `overline: .raw("Over")` instead.
>
> As soon as `description`, `overline`, `extraLabel` or `helperText` is given with a literal next to a literal label
> (`OUDSListItemData(label: "Foo", description: "Bar")`) the new initializer is selected without any warning.

**Reason for Change**: Unify the API so that every textual field of a list item can carry
rich text, not only the overline, without multiplying initializer overloads.

### `OUDSBulletList.Item` — unified initializer

> The deprecated overloads described below were removed in [v4.0.0](#v330--v400).

The three initializers of `OUDSBulletList.Item` (`String`, `AttributedString` and `LocalizedStringKey`)
are deprecated and replaced by a single one taking an ``OUDSTextualContent``:

```swift
public init(_ text: OUDSTextualContent,
            subListType: OUDSBulletList.Type? = nil,
            subListTextStyle: OUDSBulletList.TextStyle? = nil,
            subListHasBoldText: Bool? = nil,
            @OUDSBulletListItemBuilder subItems: () -> [OUDSBulletList.Item] = { [] })
```

**Impact**: Low — all existing call sites keep working; only deprecation warnings appear.
String literals still work as is (`OUDSBulletList.Item("Label")` is `.raw("Label")`), without warning.

| Before (deprecated) | After (v3.2) |
|---|---|
| `OUDSBulletList.Item("Foo")` with a literal | unchanged |
| `OUDSBulletList.Item(someString)` | `OUDSBulletList.Item(.raw(someString))` |
| `OUDSBulletList.Item(myAttributedString)` | `OUDSBulletList.Item(.rich(myAttributedString))` |
| `OUDSBulletList.Item(LocalizedStringKey("key"), bundle: .module)` | `OUDSBulletList.Item(.localized("key", bundle: .module))` |

**Required Action**:
- Replace `Item(someString)` with `Item(.raw(someString))` when the value is not a literal.
- Replace `Item(myAttributedString)` with `Item(.rich(myAttributedString))`.
- Replace `Item(LocalizedStringKey(…), tableName:, bundle:)` with `Item(.localized(…, tableName:, bundle:))`.

**Reason for Change**: Unify the API around `OUDSTextualContent` without multiplying initializer overloads.

### `OUDSAlertMessage` — unified initializers

> The eight deprecated initializer overloads described below were removed in [v4.0.0](#v330--v400).

The eight initializers of `OUDSAlertMessage` (label as `String` or `LocalizedStringKey` × `description` as `String` or
`AttributedString` × `bulletList` as `[String]` or `[AttributedString]`) are deprecated and replaced by two unified ones:

```swift
public init(label: String,
            status: OUDSAlertStatus = .positive,
            description: OUDSTextualContent? = nil,
            bulletList: [OUDSTextualContent] = [],
            link: Link? = nil,
            onClose: (() -> Void)? = nil)

public init(_ key: LocalizedStringKey,
            tableName: String? = nil,
            bundle: Bundle = .main,
            status: OUDSAlertStatus = .positive,
            description: OUDSTextualContent? = nil,
            bulletList: [OUDSTextualContent] = [],
            link: Link? = nil,
            onClose: (() -> Void)? = nil)
```

**Impact**: Low — all existing call sites keep working; only deprecation warnings appear.
String literals still work as is (`description: "Foo"`, `bulletList: ["A", "B"]`), without warning.

| Before (deprecated) | After (v3.2) |
|---|---|
| `description: "Foo"` / `bulletList: ["A", "B"]` with literals | unchanged |
| `description: someString` | `description: .raw(someString)` |
| `description: myAttributedString` | `description: .rich(myAttributedString)` |
| `bulletList: someStrings` | `bulletList: someStrings.map { .raw($0) }` |
| `bulletList: myAttributedStrings` | `bulletList: myAttributedStrings.map { .rich($0) }` |

**Required Action**:
- Replace `description: myAttributedString` with `description: .rich(myAttributedString)`.
- Replace `description: someStringVariable` with `description: .raw(someStringVariable)`.
- Replace `bulletList: [AttributedString]` and `bulletList: [String]` variables with arrays of `.rich(…)` / `.raw(…)`;
  an array literal can also mix raw literals, `.localized(…)` and `.rich(…)`.

> **Note on string literals**: with the `LocalizedStringKey` initializer, `description: "abc"` (a bare literal) may select a deprecated
> initializer and emit a deprecation warning, because `AttributedString` is itself expressible by a string literal.
> Write `description: .raw("abc")` to select the new initializer.

**Reason for Change**: Unify the API around `OUDSTextualContent` without multiplying initializer overloads.

### `OUDSSwitchItem` — unified initializers

> The deprecated overloads described below were removed in [v4.0.0](#v330--v400).

The four initializers of `OUDSSwitchItem` (label as `String` or `LocalizedStringKey` × `errorText` as `String` or `AttributedString`)
are deprecated and replaced by two unified ones taking `errorText: OUDSTextualContent? = nil`.

**Impact**: Low — all existing call sites keep working; only deprecation warnings appear.

| Before (deprecated) | After (v3.2) |
|---|---|
| `errorText: someString` | `errorText: .raw(someString)` |
| `errorText: "Message"` (literal) | `errorText: .raw("Message")` |
| `errorText: myAttributedString` | `errorText: .rich(myAttributedString)` |
| `errorText: nil` or no `errorText` | unchanged |

> **Note on string literals**: `errorText: "abc"` (a bare literal) may select a deprecated initializer and emit a deprecation warning,
> because `AttributedString` is itself expressible by a string literal. Write `errorText: .raw("abc")` to select the new initializer.

**Required Action**:
- Replace `errorText: myAttributedString` with `errorText: .rich(myAttributedString)`.
- Replace `errorText: someStringVariable` or `errorText: "Message"` with `errorText: .raw(…)`.

**Reason for Change**: Unify the API around `OUDSTextualContent` without multiplying initializer overloads.

### `OUDSCheckboxItem` — unified initializers

> The deprecated overloads described below were removed in [v4.0.0](#v330--v400).

The four initializers of `OUDSCheckboxItem` (label as `String` or `LocalizedStringKey` × `errorText` as `String` or `AttributedString`)
are deprecated and replaced by two unified ones taking `errorText: OUDSTextualContent? = nil`.

**Impact**: Low — all existing call sites keep working; only deprecation warnings appear.

| Before (deprecated) | After (v3.2) |
|---|---|
| `errorText: someString` | `errorText: .raw(someString)` |
| `errorText: "Message"` (literal) | `errorText: .raw("Message")` |
| `errorText: myAttributedString` | `errorText: .rich(myAttributedString)` |
| `errorText: nil` or no `errorText` | unchanged |

> **Note on string literals**: `errorText: "abc"` (a bare literal) may select a deprecated initializer and emit a deprecation warning,
> because `AttributedString` is itself expressible by a string literal. Write `errorText: .raw("abc")` to select the new initializer.

**Required Action**:
- Replace `errorText: myAttributedString` with `errorText: .rich(myAttributedString)`.
- Replace `errorText: someStringVariable` or `errorText: "Message"` with `errorText: .raw(…)`.

**Reason for Change**: Unify the API around `OUDSTextualContent` without multiplying initializer overloads.

### `OUDSRadioItem` — unified initializers

> The deprecated overloads described below were removed in [v4.0.0](#v330--v400).

The four initializers of `OUDSRadioItem` (label as `String` or `LocalizedStringKey` × `errorText` as `String` or `AttributedString`)
are deprecated and replaced by two unified ones taking `errorText: OUDSTextualContent? = nil`.

**Impact**: Low — all existing call sites keep working; only deprecation warnings appear.

| Before (deprecated) | After (v3.2) |
|---|---|
| `errorText: someString` | `errorText: .raw(someString)` |
| `errorText: "Message"` (literal) | `errorText: .raw("Message")` |
| `errorText: myAttributedString` | `errorText: .rich(myAttributedString)` |
| `errorText: nil` or no `errorText` | unchanged |

> **Note on string literals**: `errorText: "abc"` (a bare literal) may select a deprecated initializer and emit a deprecation warning,
> because `AttributedString` is itself expressible by a string literal. Write `errorText: .raw("abc")` to select the new initializer.

**Required Action**:
- Replace `errorText: myAttributedString` with `errorText: .rich(myAttributedString)`.
- Replace `errorText: someStringVariable` or `errorText: "Message"` with `errorText: .raw(…)`.

**Reason for Change**: Unify the API around `OUDSTextualContent` without multiplying initializer overloads.

### `OUDSCheckboxItemIndeterminate` — `errorText` as `OUDSTextualContent`

> The deprecated overloads described below were removed in [v4.0.0](#v330--v400).

The two initializers of `OUDSCheckboxItemIndeterminate` (label as `String` or `LocalizedStringKey`) now take `errorText: OUDSTextualContent? = nil`
instead of `errorText: String? = nil`. The error message can now also be a localized string or a rich `AttributedString`, which was not possible before.
The former initializers taking `errorText: String?` are deprecated.

**Impact**: Low — all existing call sites keep working; only calls passing a `String` variable emit a deprecation warning.
String literals, `nil` or omitted `errorText` still work as is, without warning.

| Before (deprecated) | After (v3.2) |
|---|---|
| `errorText: someString` | `errorText: .raw(someString)` |
| `errorText: "Message"` (literal), `nil` or omitted | unchanged |

**Required Action**:
- Replace `errorText: someStringVariable` with `errorText: .raw(someStringVariable)`.

**Reason for Change**: Unify the API around `OUDSTextualContent` and let the error message be rich or localized like for the other checkbox, radio and switch items.

### `OUDSPinCodeInput` — unified initializer and `textualError` status

> In [v4.0.0](#v330--v400), the deprecated overloads and error cases described below were removed, and `.textualError(message:)` was renamed `.error(message:)`.

The three initializers of `OUDSPinCodeInput` (`helperText` as `String`, `AttributedString`, or `LocalizedStringKey` with `helperText key:`, `tableName:` and `bundle:`)
are deprecated and replaced by a single one taking `helperText: OUDSTextualContent? = nil`.

The `OUDSPinCodeInput.Status` cases `.error(message: String)` and `.richError(message: AttributedString)` are deprecated and replaced by
`.textualError(message: OUDSTextualContent)` in v3.2.

**Impact**: Low — all existing call sites keep working; only deprecation warnings appear.

| Before (deprecated) | After (v3.2) |
|---|---|
| `helperText: someString` or `helperText: "Message"` | `helperText: .raw(…)` |
| `helperText: myAttributedString` | `helperText: .rich(myAttributedString)` |
| `helperText: LocalizedStringKey("key"), tableName: t, bundle: b` | `helperText: .localized("key", tableName: t, bundle: b)` |
| `status: .error(message: "Message")` | `status: .textualError(message: "Message")` |
| `status: .richError(message: myAttributedString)` | `status: .textualError(message: .rich(myAttributedString))` |
| `helperText: nil` or no `helperText` | unchanged |

> **Note on string literals**: `helperText: "abc"` (a bare literal) may select a deprecated initializer and emit a deprecation warning,
> because `AttributedString` and `LocalizedStringKey` are themselves expressible by a string literal. Write `helperText: .raw("abc")` to select the new initializer.

**Required Action**:
- Replace `helperText: myAttributedString` with `helperText: .rich(myAttributedString)`.
- Replace `helperText: someStringVariable` or `helperText: "Message"` with `helperText: .raw(…)`.
- Replace `helperText: LocalizedStringKey(…), tableName:, bundle:` with `helperText: .localized(…, tableName:, bundle:)`.
- Replace `.error(message:)` and `.richError(message:)` with `.textualError(message:)`.

**Reason for Change**: Unify the API around `OUDSTextualContent` without multiplying initializer overloads or status cases.

### `OUDSTextInput` — unified initializers and `textualError` status

> In [v4.0.0](#v330--v400), the four deprecated initializer overloads and the deprecated error cases described below were removed. `.textualError(message:)` was renamed `.error(message:)`.

The four initializers of `OUDSTextInput` (label as `String` or `LocalizedStringKey` × `helperText` as `String` or `AttributedString`)
are deprecated and replaced by two unified ones taking `helperText: OUDSTextualContent? = nil`.

The `OUDSTextInput.Status` cases `.error(message: String)` and `.richError(message: AttributedString)` are deprecated and replaced by
`.textualError(message: OUDSTextualContent)` in v3.2.
This `Status` is also the one used by `OUDSPasswordInput`.

**Impact**: Low — all existing call sites keep working; only deprecation warnings appear.

| Before (deprecated) | After (v3.2) |
|---|---|
| `helperText: someString` or `helperText: "Message"` | `helperText: .raw(…)` |
| `helperText: myAttributedString` | `helperText: .rich(myAttributedString)` |
| `status: .error(message: "Message")` | `status: .textualError(message: "Message")` |
| `status: .richError(message: myAttributedString)` | `status: .textualError(message: .rich(myAttributedString))` |
| `helperText: nil` or no `helperText` | unchanged |

> **Note on string literals**: `helperText: "abc"` (a bare literal) may select a deprecated initializer and emit a deprecation warning,
> because `AttributedString` is itself expressible by a string literal. Write `helperText: .raw("abc")` to select the new initializer.

**Required Action**:
- Replace `helperText: myAttributedString` with `helperText: .rich(myAttributedString)`.
- Replace `helperText: someStringVariable` or `helperText: "Message"` with `helperText: .raw(…)`.
- Replace `.error(message:)` and `.richError(message:)` with `.textualError(message:)`.

**Reason for Change**: Unify the API around `OUDSTextualContent` without multiplying initializer overloads or status cases.

### `OUDSPasswordInput` — unified initializers

> The deprecated overloads described below were removed in [v4.0.0](#v330--v400).

The four initializers of `OUDSPasswordInput` (label as `String` or `LocalizedStringKey` × `helperText` as `String` or `AttributedString`)
are deprecated and replaced by two unified ones taking `helperText: OUDSTextualContent? = nil`.
Its `status` is the `OUDSTextInput.Status`: see the `OUDSTextInput` section above for `.textualError(message:)`.

**Impact**: Low — all existing call sites keep working; only deprecation warnings appear.

| Before (deprecated) | After (v3.2) |
|---|---|
| `helperText: someString` or `helperText: "Message"` | `helperText: .raw(…)` |
| `helperText: myAttributedString` | `helperText: .rich(myAttributedString)` |
| `helperText: nil` or no `helperText` | unchanged |

> **Note on string literals**: `helperText: "abc"` (a bare literal) may select a deprecated initializer and emit a deprecation warning,
> because `AttributedString` is itself expressible by a string literal. Write `helperText: .raw("abc")` to select the new initializer.

**Required Action**:
- Replace `helperText: myAttributedString` with `helperText: .rich(myAttributedString)`.
- Replace `helperText: someStringVariable` or `helperText: "Message"` with `helperText: .raw(…)`.
- Replace `status: .error(message:)` and `.richError(message:)` with `.textualError(message:)`.

**Reason for Change**: Unify the API around `OUDSTextualContent` without multiplying initializer overloads.

### `OUDSTextArea` — `textual` helper text and `textualError` status

> In [v4.0.0](#v330--v400), the deprecated helper text and error status cases described below were removed. `.textualError(message:)` was renamed `.error(message:)`, while `HelperText.textual(_:)` kept its name.

`OUDSTextArea` has no initializer to deprecate, but its two enums changed:
- `OUDSTextArea.HelperText.plain(String)` and `.rich(AttributedString)` are deprecated and replaced by `.textual(_: OUDSTextualContent)`.
  `.charactersMaxCount(_:)` is unchanged.
- `OUDSTextArea.Status.error(message: String)` and `.richError(message: AttributedString)` are deprecated and replaced by
  `.textualError(message: OUDSTextualContent)` in v3.2.

**Impact**: Low — all existing call sites keep working; only deprecation warnings appear.

| Before (deprecated) | After (v3.2) |
|---|---|
| `helperText: .plain("Message")` | `helperText: .textual("Message")` |
| `helperText: .plain(someString)` | `helperText: .textual(.raw(someString))` |
| `helperText: .rich(myAttributedString)` | `helperText: .textual(.rich(myAttributedString))` |
| `status: .error(message: "Message")` | `status: .textualError(message: "Message")` |
| `status: .richError(message: myAttributedString)` | `status: .textualError(message: .rich(myAttributedString))` |
| `helperText: .charactersMaxCount(500)` | unchanged |

**Required Action**:
- Replace `.plain(…)` with `.textual(…)` (a string literal is enough, a `String` variable needs `.raw(…)`).
- Replace `.rich(myAttributedString)` with `.textual(.rich(myAttributedString))`.
- Replace `.error(message:)` and `.richError(message:)` with `.textualError(message:)`.

**Reason for Change**: Unify the API around `OUDSTextualContent` without multiplying enum cases.

### Compatibility

- **Backward Compatibility**: Yes

## v2.3.0 → v3.0.0

### Overview

Tokens version 2.6 are integrated in the OUDS code base and contains several breaking changes
with renamed or delete tokens, at least at components tokens levels.

### Before You Begin

#### Prerequisites

- Use version 2.3 or older

### Renamed component tokens of button

The tokens of sizes and spaces for `button` component have been renamed.

**Impact**: High

| Old v2 name | New v3 name |
|-------------|---|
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

For example, before:
```swift
theme.button.sizeMinHeight
```
and after:
```swift
theme.button.sizeMinHeightDefault
```

**Required Action**:
- Add suffix `Default` to the components tokens of sizes and spaces for `button` component

**Reason for Change**: Renaming of tokens in Figma specification

### Renamed component tokens of tag

Some component tokens for `tag` component have been renamed.

**Impact**: High

| Old v2 name | New v3 name |
|-------------|---|
| `spaceInsetLoaderSmall` | `spaceInsetProgressIndicatorSmall` |
| `spaceInsetLoaderDefault` | `spaceInsetProgressIndicatorDefault` |

For example, before:
```swift
theme.tag.spaceInsetLoaderSmall
```
and after:
```swift
theme.tag.spaceInsetProgressIndicatorSmall
```

**Required Action**:
- `Loader` must be replaced by `ProgressIndicator`

**Reason for Change**: Renaming of tokens in Figma specification

### Tag loading API change — `hasLoader` removed, `progress` added

The `hasLoader: Bool` parameter of `OUDSTag(label:...)` and `OUDSTag(_ key:...)` has been removed.
Loading tags must now be built exclusively with the dedicated `loadingLabel` / `loadingKey` initializers,
which also gained a new optional `progress: Double?` parameter (nil for indeterminate progress, a value
between 0.0 and 1.0 for determinate progress), mirroring the `OUDSButton.Style.loading(progress:)` change.

**Impact**: High

**Before (v2.3.0)**:
```swift
OUDSTag(label: "Processing...", hasLoader: true)
OUDSTag(loadingLabel: "Processing...")
```

**After (v3.0.0)**:
```swift
// Indeterminate progress
OUDSTag(loadingLabel: "Processing...")

// Determinate progress with percent
OUDSTag(loadingLabel: "Processing...", progress: 0.75)
```

**Required Action**:
- Replace any use of `OUDSTag(label:hasLoader: true, ...)` or `OUDSTag(_ key:hasLoader: true, ...)` with `OUDSTag(loadingLabel:...)` or `OUDSTag(loadingKey:...)`
- The `hasLoader` parameter no longer exists on `OUDSTag(label:...)` / `OUDSTag(_ key:...)`; simply remove it if it was `false`
- Optionally pass a `progress` value to `OUDSTag(loadingLabel:...)` / `OUDSTag(loadingKey:...)` for a determinate progress indicator

**Reason for Change**: Use the circular progress indicator in determinate or indeterminate variant, and avoid an ambiguous API mixing status and loading tags in a single initializer

### Renamed component tokens of link

The tokens of sizes and spaces for `link` component have been renamed.

**Impact**: High

| Old v2 name | New v3 name |
|-------------|---|
| `spacePaddingBlock` | `spacePaddingBlockDefault` |
| `sizeMinWidthDefault`| `sizeMinWidth `|

For example, before:
```swift
theme.link.spacePaddingBlock
```
and after:
```swift
theme.link.spacePaddingBlockDefault
```

**Required Action**:
- Add suffix `Default` to some of the components tokens of sizes and spaces for `link` component

**Reason for Change**: Renaming of tokens in Figma specification

### Renamed component tokens of accordion

The tokens of spaces for `accordion` component have been renamed.

**Impact**: High

| Old v2 name | New v3 name |
|-------------|-------------|
| `spacePaddingBlockBottomSlotListItemContainerMobile` | `spacePaddingBlockBottomSlotContainerMobile` |
| `spacePaddingBlockBottomSlotListItemContainerTablet` | `spacePaddingBlockBottomSlotContainerTablet` |

For example, before:
```swift
theme.accordion.spacePaddingBlockBottomSlotListItemContainerMobile
```
and after:
```swift
theme.accordion.spacePaddingBlockBottomSlotContainerMobile
```

**Required Action**:
- Remove `ListItem` from the token names for `accordion` component

**Reason for Change**: Renaming of tokens in Figma specification

### Renamed component tokens of alert components

The token of size for `alert message` component has been renamed.

**Impact**: High

| Old v2 name | New v3 name |
|-------------|-------------|
| `sizeIcon`  | `sizeAsset` |

For example, before:
```swift
theme.alertMessage.sizeIcon
```
and after:
```swift
theme.alert.sizeAsset
```

**Required Action**:
- Replace `sizeIcon` by `sizeAsset` for `alertMessage` component, and change name of token provider

**Reason for Change**: Renaming of tokens in Figma specification

### Removed icon component token

An old deprecated token has finally been removed from `icon` component tokens.

**Impact**: High

**Required Action**:
- Replace any use of `theme.icon.colorContentDefault` by `theme.colors.contentDefault` if relevant

### Rename control item tokens providers

The tokens provider for `control item` has been renamed to `list item`.
This affects both the theme accessor and all public Swift types (classes, protocols).

**Impact**: High

**Required Action**:
- Replace any use of `theme.controlItem` by `theme.listItem`
- Rename Swift types according to the table below:

| Old type (v2.3.0) | New type (v3.0.0) |
|---|---|
| `OrangeThemeControlItemComponentTokensProvider` | `OrangeThemeListItemComponentTokensProvider` |
| `OrangeCompactThemeControlItemComponentTokensProvider` | `OrangeCompactThemeListItemComponentTokensProvider` |
| `SoshThemeControlItemComponentTokensProvider` | `SoshThemeListItemComponentTokensProvider` |
| `WireframeThemeControlItemComponentTokensProvider` | `WireframeThemeListItemComponentTokensProvider` |
| `AllControlItemComponentTokensProvider` | `AllListItemComponentTokensProvider` |
| `ControlItemComponentTokens` | `ListItemComponentTokens` |

```swift
// Before (v2.3.0)
class MyProvider: OrangeThemeControlItemComponentTokensProvider { … }
let provider: AllControlItemComponentTokensProvider = MyProvider()

// After (v3.0.0)
class MyProvider: OrangeThemeListItemComponentTokensProvider { … }
let provider: AllListItemComponentTokensProvider = MyProvider()
```

**Reason for Change**: "control item" does not exist anymore in Figma but "list item" does

### Changes in layout of OUDS chip picker data

To be aligned with new `OUDSImage` logic, the `Layout` for the `OUDSChipPickerData` has been refactored.

**Before (v2.3.0)**:
```swift
.icon(icon: Image("someImage"), accessibilityLabel: "Foo", renderingMode: .original)
.textAndIcon(text: "Foo", icon: Image("someImage"), renderingMode: .original)
```

**After (v3.0.0)**:
```swift
.image(image: OUDSImage(asset: Image("someImage"), accessibilityLabel: "Foo", renderingMode: .original))
.textAndImage(text: "Foo", image: OUDSImage(asset: Image("someImage"), renderingMode: .original))
```

**Impact**: High

**Required Action**:
- Replace any use of `.icon(icon:accessibilityLabel:renderingMode)` by `.image(image:)`
- Replace any use of `.textAndIcon(text:icon)` by `.textAndImage(text:image:)`

**Reason for Change**: Use new `OUDSImage` API

### Alert status cases parameter names

To be aligned with new `OUDSImage` API, the parameter names of `alert status` cases have been changed.

**Before (v2.3.0)**:
```swift
.neutral(icon: someOudsImage)
.accent(icon: someOudsImage)
```

**After (v3.0.0)**:
```swift
.neutral(image: someOudsImage)
.accent(image: someOudsImage)
```

**Impact**: High

**Required Action**:
- Replace any use of `.neutral(icon:)` by `.neutral(image:)`
- Replace any use of `.accent(icon:)` by `.accent(image:)`

**Reason for Change**: Use new `OUDSImage` API

### Badge icon status

To be aligned with new `OUDSImage` API, the `accent` and `neutral` `badge icon status` cases have been updated.

**Before (v2.3.0)**:
```swift
.neutral(icon: Image("someImage"), flipped: false, renderingMode: .original)
.accent(icon: Image("someImage"), flipped: false, renderingMode: .original)
```

**After (v3.0.0)**:
```swift
.neutral(image: OUDSImage(asset: Image("someImage"), flipped: false, renderingMode: .original))
.accent(image: OUDSImage(asset: Image("someImage"), flipped: false, renderingMode: .original))
```

**Impact**: High

**Required Action**:
- Replace any use of `.neutral(icon:flipped:renderingMode)` by `.neutral(image:)`
- Replace any use of `.accent(icon:flipped:renderingMode:)` by `.accent(image:)`

**Reason for Change**: Use new `OUDSImage` API

### Renamed legacy layout modifier

The `.forceOUDSLegacyTabBar()` view modifier and its underlying `OUDSLegacyTabBarModifier` type have been renamed to reflect a broader layout scope.

**Impact**: High

| Old v2 name | New v3 name |
|---|---|
| `forceOUDSLegacyTabBar` | `forceOUDSLegacyLayout` |
| `OUDSLegacyTabBarModifier` | `OUDSLegacyLayoutModifier` |

**Before (v2.3.0)**:
```swift
SomeView()
    .forceOUDSLegacyTabBar()

let modifier: OUDSLegacyTabBarModifier = ...
```

**After (v3.0.0)**:
```swift
SomeView()
    .forceOUDSLegacyLayout()

let modifier: OUDSLegacyLayoutModifier = ...
```

**Required Action**:
- Replace any call to `.forceOUDSLegacyTabBar()` with `.forceOUDSLegacyLayout()`
- Replace any reference to `OUDSLegacyTabBarModifier` with `OUDSLegacyLayoutModifier`

**Reason for Change**: The modifier is no longer specific to the tab bar; it applies to the overall layout.

### OUDSLink indicator — `.back` renamed to `.previous`

The `OUDSLink.Indicator` enum case for backward navigation has been renamed from `.back` to `.previous`.

**Impact**: High

**Before (v2.3.0)**:
```swift
OUDSLink(text: "Back", indicator: .back, size: .default) { }
```

**After (v3.0.0)**:
```swift
OUDSLink(text: "Back", indicator: .previous, size: .default) { }
```

**Required Action**:
- Replace any use of `indicator: .back` with `indicator: .previous` in `OUDSLink` calls

**Reason for Change**: Improved semantic clarity — `.previous` better describes the navigation direction relative to the current page.

### Text area loading case has now optional value

Because the `OUDSTextArea` component now uses `OUDSCircularProgressIndicator`, a `progress` value can be assigned to the indicator.
This new `progress` parameter even if *optional* can break pattern matching.

**Impact**: Low

**Before (v2.3.0)**:
```swift
OUDSTextArea.Status.loading()
```

**After (v3.0.0)**:
```swift
OUDSTextArea.Status.loading(someProgresValue)
```

### Button for loading style

The `OUDSButton.Style` enum case for loading takes an optional progress (nil for indeterminate progress, Double for a percentage of progress).

**Impact**: High

**Before (v2.3.0)**:
```swift
OUDSButton(text: "Back", style: .loading, size: .default) { }
```

**After (v3.0.0)**:
```swift
// Indeterminate progress
OUDSButton(text: "Back", style: .loading(), size: .default) { }

// Determinate progress with percent
OUDSButton(text: "Back", style: .loading(progress: 0.75), size: .default) { }
```

**Required Action**:
- Replace any use of `style: .loading` with `style: .loading()` in `OUDSButton` calls

**Reason for Change**: Use the circular progress indicator in determinate or indeterminate variant. 

### Compatibility

- **Backward Compatibility**: No
- **v2.3.0 Support**: None

## v2.2.0 → v2.3.0

### Overview

Work on original images integrations in components brings API updates to group parameters related
to images / icons into one single object type. `OUDSIcon` is now `OUDSImage`.

### Before You Begin

#### Prerequisites

- Use version 2.2 or older

### Renamed OUDSIcon

The `OUDSIcon` type is deprecated. Use instead `OUDSImage`.

**Impact**: Low

**Before (v2.2.0)**:
```swift
OUDSIcon(asset: Image("ic_heart"), accessibilityLabel: LocalizedStringKey("like_icon"), bundle: Bundle.module)
OUDSIcon(asset: Image("ic_heart"), accessibilityLabel: "Like", renderingMode: .original)
```

**After (v2.3.0)**:
```swift
OUDSImage(asset: Image("ic_heart"), accessibilityLabel: LocalizedStringKey("like_icon"), bundle: Bundle.module)
OUDSImage(asset: Image("ic_heart"), accessibilityLabel: "Like", renderingMode: .original)
```

**Required Action**:
- Rename the `OUDSIcon` calls by `OUDSImage`

**Reason for Change**: "icon" is too strict in meanings, "image" is more open.

### Deprecated OUDSButton initialisers with `icon` parameter

`OUDSButton` initialisers that accepted a bare `Image` together with separate `icon`, `flipIcon`, `renderingMode` and `accessibilityLabel` parameters are deprecated.
Use the new initialisers that accept an `OUDSImage` value instead; `OUDSImage` encapsulates the asset, the flip flag, the rendering mode and the accessibility label in one object.

**Impact**: Low

**Before (v2.2.0)**:

```swift
// Text + icon (String label)
OUDSButton(text: "Like", icon: Image("ic_heart"), appearance: .default) {}

// Text + icon (flipped for RTL, original rendering)
OUDSButton(text: "Back", icon: Image("ic_chevron"), flipIcon: true, renderingMode: .original, appearance: .default) {}

// Text + icon (LocalizedStringKey)
OUDSButton(LocalizedStringKey("action_like"), icon: Image("ic_heart"), appearance: .default) {}

// Icon only (String accessibility label)
OUDSButton(icon: Image("ic_heart"), accessibilityLabel: "Like", appearance: .default) {}

// Icon only (LocalizedStringKey accessibility label)
OUDSButton(icon: Image("ic_heart"), accessibilityLabel: LocalizedStringKey("like_icon"), bundle: Bundle.module, appearance: .default) {}
```

**After (v2.3.0)**:

```swift
// Text + icon (no accessibility label needed on OUDSImage — decorative in this context)
OUDSButton(text: "Like", image: OUDSImage(asset: Image("ic_heart")), appearance: .default) {}

// Text + icon (flipped for RTL, original rendering)
OUDSButton(text: "Back", image: OUDSImage(asset: Image("ic_chevron"), flipped: true, renderingMode: .original), appearance: .default) {}

// Text + icon (LocalizedStringKey)
OUDSButton(LocalizedStringKey("action_like"), image: OUDSImage(asset: Image("ic_heart")), appearance: .default) {}

// Icon only — accessibilityLabel is now carried by OUDSImage
OUDSButton(image: OUDSImage(asset: Image("ic_heart"), accessibilityLabel: "Like"), appearance: .default) {}

// Icon only — LocalizedStringKey accessibility label
OUDSButton(image: OUDSImage(asset: Image("ic_heart"), accessibilityLabel: LocalizedStringKey("like_icon"), bundle: Bundle.module), appearance: .default) {}
```

**Required Action**:
1. Replace every `icon: Image(…)` parameter with `image: OUDSImage(asset: Image(…))`
2. Move the `flipIcon: Bool` value to `OUDSImage(asset:flipped:)` (parameter renamed `flipped`)
3. Move the `renderingMode:` value to `OUDSImage(asset:renderingMode:)`
4. Move the `accessibilityLabel:` value (both `String` and `LocalizedStringKey` forms) to `OUDSImage(asset:accessibilityLabel:)` or `OUDSImage(asset:accessibilityLabel:tableName:bundle:)`
5. Remove the now-unused `flipIcon`, `renderingMode` and `accessibilityLabel` parameters from the `OUDSButton` call site

**Reason for Change**: Grouping image-related parameters (`icon`, `flipIcon`, `renderingMode`, `accessibilityLabel`) into one `OUDSImage` object makes the call site cleaner, reduces the number of parameters on `OUDSButton`, and aligns with the same pattern used by other components (`OUDSLink`, `OUDSSuggestionChip`, `OUDSFilterChip`, …).

### Deprecated OUDSCheckboxItem, OUDSCheckboxItemIndeterminate and OUDSCheckboxPickerData initialisers with `icon` parameter

Initialisers of `OUDSCheckboxItem`, `OUDSCheckboxItemIndeterminate` and `OUDSCheckboxPickerData` that accepted a bare `Image` together with separate `flipIcon` and `renderingMode` parameters are deprecated.
Use the new initialisers that accept an `OUDSImage?` value instead; `OUDSImage` encapsulates the asset, the flip flag and the rendering mode in one object.

**Impact**: Low

**Parameter mapping** (applies to all three types):

| Old parameter | New location |
|---|---|
| `icon: Image(…)` | `image: OUDSImage(asset: Image(…))` |
| `flipIcon: true` | `OUDSImage(asset:, flipped: true)` — omit if `false` (default) |
| `renderingMode: .original` | `OUDSImage(asset:, renderingMode: .original)` — omit if `.template` (default) |

#### OUDSCheckboxItem

**Before (v2.2.0)**:
```swift
OUDSCheckboxItem("Label", isOn: $isOn, icon: Image(decorative: "ic_heart"), isReversed: true)
OUDSCheckboxItem("Label", isOn: $isOn, icon: Image(decorative: "il_brand"), renderingMode: .original)
OUDSCheckboxItem("Label", isOn: $isOn, icon: Image(systemName: "figure.handball"),
                 flipIcon: layoutDirection == .rightToLeft)
OUDSCheckboxItem(LocalizedStringKey("agree_terms"), bundle: Bundle.module, isOn: $isOn,
                 icon: Image(decorative: "ic_heart"), renderingMode: .original)
```

**After (v2.3.0)**:
```swift
OUDSCheckboxItem("Label", isOn: $isOn,
                 image: OUDSImage(asset: Image(decorative: "ic_heart")), isReversed: true)
OUDSCheckboxItem("Label", isOn: $isOn,
                 image: OUDSImage(asset: Image(decorative: "il_brand"), renderingMode: .original))
OUDSCheckboxItem("Label", isOn: $isOn,
                 image: OUDSImage(asset: Image(systemName: "figure.handball"),
                                  flipped: layoutDirection == .rightToLeft))
OUDSCheckboxItem(LocalizedStringKey("agree_terms"), bundle: Bundle.module, isOn: $isOn,
                 image: OUDSImage(asset: Image(decorative: "ic_heart"), renderingMode: .original))
```

#### OUDSCheckboxItemIndeterminate

**Before (v2.2.0)**:
```swift
OUDSCheckboxItemIndeterminate("Label", selection: $state,
                               icon: Image(decorative: "ic_heart"), isReversed: true)
OUDSCheckboxItemIndeterminate("Label", selection: $state,
                               icon: Image(decorative: "il_brand"), renderingMode: .original)
```

**After (v2.3.0)**:
```swift
OUDSCheckboxItemIndeterminate("Label", selection: $state,
                               image: OUDSImage(asset: Image(decorative: "ic_heart")), isReversed: true)
OUDSCheckboxItemIndeterminate("Label", selection: $state,
                               image: OUDSImage(asset: Image(decorative: "il_brand"), renderingMode: .original))

// New in v2.3.0: LocalizedStringKey variant now available
OUDSCheckboxItemIndeterminate(LocalizedStringKey("select_all"), bundle: Bundle.module, selection: $state,
                               image: OUDSImage(asset: Image(decorative: "ic_heart")))
```

#### OUDSCheckboxPickerData

**Before (v2.2.0)**:
```swift
OUDSCheckboxPickerData(tag: "a", label: "Option A", icon: Image(systemName: "flame"))
OUDSCheckboxPickerData(tag: "b", label: "Option B",
                       icon: Image(decorative: "il_brand"), renderingMode: .original)
```

**After (v2.3.0)**:
```swift
OUDSCheckboxPickerData(tag: "a", label: "Option A",
                       image: OUDSImage(asset: Image(systemName: "flame")))
OUDSCheckboxPickerData(tag: "b", label: "Option B",
                       image: OUDSImage(asset: Image(decorative: "il_brand"), renderingMode: .original))
```

**Required Action**:
1. Replace every `icon: Image(…)` parameter with `image: OUDSImage(asset: Image(…))`
2. Move `flipIcon: Bool` → `OUDSImage(asset:, flipped:)` (omit if `false`)
3. Move `renderingMode:` → `OUDSImage(asset:, renderingMode:)` (omit if `.template`)
4. Remove the now-unused `flipIcon` and `renderingMode` parameters from the call site

**Reason for Change**: Grouping image-related parameters into one `OUDSImage` object reduces the number of parameters, makes the call site cleaner, and aligns `OUDSCheckboxItem` with the same pattern applied to `OUDSButton` and other components.

### Deprecated OUDSRadioItem and OUDSRadioPickerData initialisers with `icon` parameter

Initialisers of `OUDSRadioItem` and `OUDSRadioPickerData` that accepted a bare `Image` together with separate `flipIcon` and `renderingMode` parameters are deprecated.
Use the new initialisers that accept an `OUDSImage?` value instead.

**Impact**: Low

**Parameter mapping** (applies to both types):

| Old parameter | New location |
|---|---|
| `icon: Image(…)` | `image: OUDSImage(asset: Image(…))` |
| `flipIcon: true` | `OUDSImage(asset:, flipped: true)` — omit if `false` (default) |
| `renderingMode: .original` | `OUDSImage(asset:, renderingMode: .original)` — omit if `.template` (default) |

#### OUDSRadioItem

**Before (v2.2.0)**:
```swift
OUDSRadioItem("Label", isOn: $isOn, icon: Image(decorative: "ic_heart"), isReversed: true)
OUDSRadioItem("Label", isOn: $isOn, icon: Image(decorative: "il_brand"), renderingMode: .original)
OUDSRadioItem("Label", isOn: $isOn, icon: Image(systemName: "chevron.right"),
              flipIcon: layoutDirection == .rightToLeft)
OUDSRadioItem(LocalizedStringKey("option_label"), bundle: Bundle.module, isOn: $isOn,
              icon: Image(decorative: "ic_heart"), renderingMode: .original)
```

**After (v2.3.0)**:
```swift
OUDSRadioItem("Label", isOn: $isOn,
              image: OUDSImage(asset: Image(decorative: "ic_heart")), isReversed: true)
OUDSRadioItem("Label", isOn: $isOn,
              image: OUDSImage(asset: Image(decorative: "il_brand"), renderingMode: .original))
OUDSRadioItem("Label", isOn: $isOn,
              image: OUDSImage(asset: Image(systemName: "chevron.right"),
                               flipped: layoutDirection == .rightToLeft))
OUDSRadioItem(LocalizedStringKey("option_label"), bundle: Bundle.module, isOn: $isOn,
              image: OUDSImage(asset: Image(decorative: "ic_heart"), renderingMode: .original))
```

#### OUDSRadioPickerData

**Before (v2.2.0)**:
```swift
OUDSRadioPickerData(tag: "a", label: "Option A", icon: Image(systemName: "flame"))
OUDSRadioPickerData(tag: "b", label: "Option B",
                    icon: Image(decorative: "il_brand"))
```

**After (v2.3.0)**:
```swift
OUDSRadioPickerData(tag: "a", label: "Option A",
                    image: OUDSImage(asset: Image(systemName: "flame")))
OUDSRadioPickerData(tag: "b", label: "Option B",
                    image: OUDSImage(asset: Image(decorative: "il_brand")))
```

**Required Action**:
1. Replace every `icon: Image(…)` parameter with `image: OUDSImage(asset: Image(…))`
2. Move `flipIcon: Bool` → `OUDSImage(asset:, flipped:)` (omit if `false`)
3. Move `renderingMode:` → `OUDSImage(asset:, renderingMode:)` (omit if `.template`)
4. Remove the now-unused `flipIcon` and `renderingMode` parameters from the call site

**Reason for Change**: Grouping image-related parameters into one `OUDSImage` object reduces the number of parameters, makes the call site cleaner, and aligns `OUDSRadioItem` with the same pattern applied to `OUDSButton`, `OUDSCheckboxItem` and other components.

### Deprecated OUDSSwitchItem initialisers with `icon` parameter

Initialisers of `OUDSSwitchItem` that accepted a bare `Image` together with separate `flipIcon` and `renderingMode` parameters are deprecated.
Use the new initialisers that accept an `OUDSImage?` value instead.

**Impact**: Low

**Parameter mapping**:

| Old parameter | New location |
|---|---|
| `icon: Image(…)` | `image: OUDSImage(asset: Image(…))` |
| `flipIcon: true` | `OUDSImage(asset:, flipped: true)` — omit if `false` (default) |
| `renderingMode: .original` | `OUDSImage(asset:, renderingMode: .original)` — omit if `.template` (default) |

**Before (v2.2.0)**:
```swift
OUDSSwitchItem("Label", isOn: $isOn, icon: Image(decorative: "ic_heart"), isReversed: true)
OUDSSwitchItem("Label", isOn: $isOn, icon: Image(decorative: "il_brand"), renderingMode: .original)
OUDSSwitchItem("Label", isOn: $isOn,
               icon: Image(systemName: "figure.handball"),
               flipIcon: layoutDirection == .rightToLeft)
OUDSSwitchItem(LocalizedStringKey("wifi_setting"), bundle: Bundle.module, isOn: $isOn,
               icon: Image(decorative: "ic_wifi"), renderingMode: .original)
```

**After (v2.3.0)**:
```swift
OUDSSwitchItem("Label", isOn: $isOn,
               image: OUDSImage(asset: Image(decorative: "ic_heart")), isReversed: true)
OUDSSwitchItem("Label", isOn: $isOn,
               image: OUDSImage(asset: Image(decorative: "il_brand"), renderingMode: .original))
OUDSSwitchItem("Label", isOn: $isOn,
               image: OUDSImage(asset: Image(systemName: "figure.handball"),
                                flipped: layoutDirection == .rightToLeft))
OUDSSwitchItem(LocalizedStringKey("wifi_setting"), bundle: Bundle.module, isOn: $isOn,
               image: OUDSImage(asset: Image(decorative: "ic_wifi"), renderingMode: .original))
```

**Required Action**:
1. Replace every `icon: Image(…)` parameter with `image: OUDSImage(asset: Image(…))`
2. Move `flipIcon: Bool` → `OUDSImage(asset:, flipped:)` (omit if `false`)
3. Move `renderingMode:` → `OUDSImage(asset:, renderingMode:)` (omit if `.template`)
4. Remove the now-unused `flipIcon` and `renderingMode` parameters from the call site

**Reason for Change**: Grouping image-related parameters into one `OUDSImage` object aligns `OUDSSwitchItem` with the same pattern applied to `OUDSButton`, `OUDSCheckboxItem`, `OUDSRadioItem` and other components.

### Deprecated OUDSFilterChip and OUDSSuggestionChip initialisers with `icon: Image` parameter

Initialisers of `OUDSFilterChip` and `OUDSSuggestionChip` that accepted a bare `Image` together with a separate `renderingMode` parameter are deprecated.
Use the new initialisers that accept an `OUDSImage` value instead.

**Impact**: Low

**Note**: Unlike other components, chips do **not** support `flipIcon` — `OUDSImage.flipped` is not used here.
The `accessibilityLabel` parameter remains on the chip itself; do not set it on `OUDSImage`.

**Parameter mapping**:

| Old parameter | New location |
|---|---|
| `icon: Image(…)` | `image: OUDSImage(asset: Image(…))` (FilterChip) / `image: OUDSImage(asset: Image(…))` (SuggestionChip — see note) |
| `renderingMode: .original` | `OUDSImage(asset:, renderingMode: .original)` — omit if `.template` (default) |

> **Note on parameter label for both chip components:**
>
> `OUDSFilterChip` and `OUDSSuggestionChip` active initialisers all use `image: OUDSImage` as the parameter label.
> Both components rename `icon:` → `image:` to be consistent with all other OUDS components.

**Before (v2.2.0)**:
```swift
OUDSSuggestionChip(icon: Image("ic_heart"), accessibilityLabel: "Heart") {}
OUDSSuggestionChip(icon: Image("ic_brand"), accessibilityLabel: "Brand", renderingMode: .original) {}
OUDSSuggestionChip(icon: Image("ic_heart"), text: "Heart") {}
OUDSSuggestionChip(icon: Image("ic_brand"), text: "Brand", renderingMode: .original) {}

OUDSFilterChip(icon: Image("ic_heart"), accessibilityLabel: "Heart", selected: true) {}
OUDSFilterChip(icon: Image("ic_brand"), accessibilityLabel: "Brand", renderingMode: .original) {}
OUDSFilterChip(icon: Image("ic_heart"), text: "Heart", selected: true) {}
OUDSFilterChip(icon: Image("ic_brand"), text: "Brand", renderingMode: .original) {}
```

**After (v2.3.0)**:
```swift
// OUDSSuggestionChip — image: OUDSImage (parameter label renamed from icon: to image: for all variants)
OUDSSuggestionChip(image: OUDSImage(asset: Image("ic_heart")), accessibilityLabel: "Heart") {}
OUDSSuggestionChip(image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), accessibilityLabel: "Brand") {}
OUDSSuggestionChip(image: OUDSImage(asset: Image("ic_heart")), text: "Heart") {}
OUDSSuggestionChip(image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), text: "Brand") {}

// OUDSFilterChip — image: OUDSImage (parameter label renamed from icon: to image:)
OUDSFilterChip(image: OUDSImage(asset: Image("ic_heart")), accessibilityLabel: "Heart", selected: true) {}
OUDSFilterChip(image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), accessibilityLabel: "Brand") {}
OUDSFilterChip(image: OUDSImage(asset: Image("ic_heart")), text: "Heart", selected: true) {}
OUDSFilterChip(image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), text: "Brand") {}
```

**Required Action**:
1. Replace `icon: Image(…)` with `OUDSImage(asset: Image(…))`
2. Move `renderingMode:` → `OUDSImage(asset:, renderingMode:)` (omit if `.template`)
3. Remove the now-unused `renderingMode` parameter from the chip call site
4. Rename the parameter label from `icon:` to `image:` (applies to both `OUDSFilterChip` and `OUDSSuggestionChip`)

**Reason for Change**: Grouping image-related parameters into one `OUDSImage` object aligns the chip components with the same pattern applied to all other OUDS components. Both rename `icon:` to `image:` for consistency.

### OUDSChipPickerData.Layout — new static factories for OUDSImage

The `@frozen` enum `OUDSChipPickerData.Layout` has been enriched with two static factory methods accepting `OUDSImage`.
The existing cases `.icon(icon:accessibilityLabel:renderingMode:)` and `.textAndIcon(text:icon:renderingMode:)` remain available for backward compatibility.

**Impact**: Low — additive change, no breaking change.

**Before (v2.2.0)**:
```swift
OUDSChipPickerData(tag: .x,
                   layout: .icon(icon: Image("ic_heart"), accessibilityLabel: "Heart"))
OUDSChipPickerData(tag: .y,
                   layout: .icon(icon: Image("ic_brand"), accessibilityLabel: "Brand",
                                 renderingMode: .original))
OUDSChipPickerData(tag: .z,
                   layout: .textAndIcon("Label", icon: Image("ic_heart")))
OUDSChipPickerData(tag: .w,
                   layout: .textAndIcon("Brand", icon: Image("ic_brand"),
                                        renderingMode: .original))
```

**After (v2.3.0)** — preferred new form using static factories:
```swift
OUDSChipPickerData(tag: .x,
                   layout: .icon(OUDSImage(asset: Image("ic_heart")), accessibilityLabel: "Heart"))
OUDSChipPickerData(tag: .y,
                   layout: .icon(OUDSImage(asset: Image("ic_brand"), renderingMode: .original),
                                 accessibilityLabel: "Brand"))
OUDSChipPickerData(tag: .z,
                   layout: .textAndIcon("Label", image: OUDSImage(asset: Image("ic_heart"))))
OUDSChipPickerData(tag: .w,
                   layout: .textAndIcon("Brand",
                                        image: OUDSImage(asset: Image("ic_brand"),
                                                         renderingMode: .original)))
```

**Required Action**:
- Migrate to the new static factory form to avoid passing `renderingMode` separately
- The old case-based form continues to compile and remains valid
- Replace `icon: Image(…)` → `image: OUDSImage(asset: Image(…))`
- **Drop the `text:` label**: the static factory `.textAndIcon(_ text: String, image:)` has its first argument unlabelled (`_`). If your call site used the enum case with an explicit `text:` label (e.g. `.textAndIcon(text: "Label", icon: ...)`), you must remove that label when switching to the factory (e.g. `.textAndIcon("Label", image: ...)`)

**Reason for Change**: `@frozen` is preserved for ABI stability. Static factories provide a cleaner API aligned with `OUDSImage` without requiring a breaking enum change.

### Deprecated OUDSTag.Status factories with `icon: Image` parameter

The static factories `OUDSTag.Status.neutral(icon:flipIcon:renderingMode:)` and `OUDSTag.Status.accent(icon:flipIcon:renderingMode:)` are deprecated.
Use the new overloads that accept an `OUDSImage` value instead with parameter named `image` instead of `icon`.

> Only the `.neutral(icon:)` and `.accent(icon:)` factories are affected.
> All other factories (`.positive`, `.negative`, `.warning`, `.info`, `.neutral(bullet:)`, `.accent(bullet:)`) are unchanged.

**Impact**: Low

**Parameter mapping**:

| Old parameter | New location |
|---|---|
| `icon: Image(…)` | `OUDSImage(asset: Image(…))` |
| `flipIcon: true` | `OUDSImage(asset:, flipped: true)` — omit if `false` (default) |
| `renderingMode: .original` | `OUDSImage(asset:, renderingMode: .original)` — omit if `.template` (default) |

**Before (v2.2.0)**:
```swift
OUDSTag(label: "Label", status: .neutral(icon: Image(decorative: "ic_heart")))
OUDSTag(label: "Label", status: .neutral(icon: Image(decorative: "ic_heart"), flipIcon: true))
OUDSTag(label: "Label", status: .neutral(icon: Image("ic_brand"), renderingMode: .original))
OUDSTag(label: "Label", status: .accent(icon: Image("ic_brand"), renderingMode: .original))
```

**After (v2.3.0)**:
```swift
OUDSTag(label: "Label", status: .neutral(image: OUDSImage(asset: Image(decorative: "ic_heart"))))
OUDSTag(label: "Label", status: .neutral(image: OUDSImage(asset: Image(decorative: "ic_heart"), flipped: true)))
OUDSTag(label: "Label", status: .neutral(image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original)))
OUDSTag(label: "Label", status: .accent(image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original)))
```

**Required Action**:
1. Replace `icon: Image(…)` with `image: OUDSImage(asset: Image(…))`
2. Move `flipIcon: Bool` → `OUDSImage(asset:, flipped:)` (omit if `false`)
3. Move `renderingMode:` → `OUDSImage(asset:, renderingMode:)` (omit if `.template`)
4. Remove the now-unused `flipIcon` and `renderingMode` parameters from the factory call

**Reason for Change**: Grouping image-related parameters into one `OUDSImage` object aligns `OUDSTag.Status` with the same pattern applied to all other OUDS components.

### Deprecated OUDSLink initialisers with `icon: Image` parameter

The two `OUDSLink` initialisers that accepted a bare `Image` together with a separate `renderingMode` parameter are deprecated.
Use the new overloads that accept an `OUDSImage?` value instead.

> The navigation initialisers (`init(text:indicator:size:action:)` and `init(_:tableName:bundle:indicator:size:action:)`) are **unchanged**.
> `OUDSLink` does not support `flipIcon` for custom icons — only navigation indicators are automatically flipped for RTL.

**Impact**: Low

**Parameter mapping**:

| Old parameter | New location |
|---|---|
| `icon: Image(…)` | `image: OUDSImage(asset: Image(…))` |
| `renderingMode: .original` | `OUDSImage(asset:, renderingMode: .original)` — omit if `.template` (default) |

**Before (v2.2.0)**:
```swift
OUDSLink(text: "Learn more", icon: Image("ic_heart"), size: .default) {}
OUDSLink(text: "Brand", icon: Image("ic_brand"), renderingMode: .original, size: .default) {}
OUDSLink(LocalizedStringKey("learn_more"), bundle: Bundle.module,
         icon: Image("ic_heart"), size: .default) {}
OUDSLink(LocalizedStringKey("brand"), bundle: Bundle.module,
         icon: Image("ic_brand"), renderingMode: .original, size: .default) {}
```

**After (v2.3.0)**:
```swift
OUDSLink(text: "Learn more", image: OUDSImage(asset: Image("ic_heart")), size: .default) {}
OUDSLink(text: "Brand", image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), size: .default) {}
OUDSLink(LocalizedStringKey("learn_more"), bundle: Bundle.module,
         image: OUDSImage(asset: Image("ic_heart")), size: .default) {}
OUDSLink(LocalizedStringKey("brand"), bundle: Bundle.module,
         image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), size: .default) {}
```

**Required Action**:
1. Replace `icon: Image(…)` with `image: OUDSImage(asset: Image(…))` — **both** the parameter label (`icon:` → `image:`) and the type (`Image` → `OUDSImage(asset:)`) must change together
2. Move `renderingMode:` → `OUDSImage(asset:, renderingMode:)` (omit if `.template`)
3. Remove the now-unused `renderingMode` parameter from the call site

> **⚠ Two-step migration trap**
>
> A common mistake is to replace the `Image(…)` value with `OUDSImage(asset: Image(…))` first (e.g. via a global find-and-replace or Xcode fix-it) while leaving the `icon:` label unchanged.
> This produces `icon: OUDSImage(asset: Image(…))` which still compiles — the deprecated `icon: Image?` init accepts it because `OUDSImage` is not `Image` — but it is incorrect.
> See the section "Renamed `image:` and `leadingImage:` parameters in active initialisers" further below.
>
> **You must always rename `icon:` → `image:` at the same time as you wrap the value in `OUDSImage(asset:)`.**

**Reason for Change**: Grouping image-related parameters into one `OUDSImage` object aligns `OUDSLink` with the same pattern applied to all other OUDS components.

### Deprecated OUDSTextInput initialisers and OUDSTextInput.TrailingAction

Both `OUDSTextInput` and its nested `TrailingAction` struct have been updated to accept `OUDSImage` instead of separate `Image`, `flipIcon`/`flipLeadingIcon`, and `renderingMode` parameters.

**Impact**: Low

#### OUDSTextInput — leadingIcon

**Parameter mapping**:

| Old parameter | New location |
|---|---|
| `leadingIcon: Image(…)` | `leadingImage: OUDSImage(asset: Image(…))` |
| `flipLeadingIcon: true` | `OUDSImage(asset:, flipped: true)` — omit if `false` (default) |
| `leadingIconRenderingMode: .original` | `OUDSImage(asset:, renderingMode: .original)` — omit if `.template` (default) |

**Before (v2.2.0)**:
```swift
OUDSTextInput(label: "Email", text: $text, leadingIcon: Image(systemName: "envelope"))
OUDSTextInput(label: "Brand", text: $text, leadingIcon: Image("ic_brand"), leadingIconRenderingMode: .original)
OUDSTextInput(label: "Label", text: $text, leadingIcon: Image("ic"), flipLeadingIcon: true)
OUDSTextInput(label: "Search", text: $text, placeholder: "Type here...", leadingIcon: Image(systemName: "magnifyingglass"))
```

**After (v2.3.0)**:
```swift
OUDSTextInput(label: "Email", text: $text, leadingImage: OUDSImage(asset: Image(systemName: "envelope")))
OUDSTextInput(label: "Brand", text: $text, leadingImage: OUDSImage(asset: Image("ic_brand"), renderingMode: .original))
OUDSTextInput(label: "Label", text: $text, leadingImage: OUDSImage(asset: Image("ic"), flipped: true))
OUDSTextInput(label: "Search", text: $text, placeholder: "Type here...", leadingImage: OUDSImage(asset: Image(systemName: "magnifyingglass")))
```

#### OUDSTextInput.TrailingAction

**Parameter mapping**:

| Old parameter | New location |
|---|---|
| `icon: Image(…)` | `image: OUDSImage(asset: Image(…))` |
| `flipIcon: true` | `OUDSImage(asset:, flipped: true)` — omit if `false` (default) |
| `renderingMode: .original` | `OUDSImage(asset:, renderingMode: .original)` — omit if `.template` (default) |

**Before (v2.2.0)**:
```swift
OUDSTextInput.TrailingAction(icon: Image("ic_cross"), actionHint: "Delete") { text = "" }
OUDSTextInput.TrailingAction(icon: Image("ic_brand"), actionHint: "Brand", renderingMode: .original) {}
```

**After (v2.3.0)**:
```swift
OUDSTextInput.TrailingAction(image: OUDSImage(asset: Image("ic_cross")), actionHint: "Delete") { text = "" }
OUDSTextInput.TrailingAction(image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), actionHint: "Brand") {}
```

**Required Action**:
1. Replace `leadingIcon: Image(…)` with `leadingImage: OUDSImage(asset: Image(…))`
2. Move `flipLeadingIcon:` → `OUDSImage(asset:, flipped:)` (omit if `false`)
3. Move `leadingIconRenderingMode:` → `OUDSImage(asset:, renderingMode:)` (omit if `.template`)
4. Replace `TrailingAction(icon: Image(…), …)` with `TrailingAction(image: OUDSImage(asset: Image(…)), …)`
5. Move `flipIcon:` and `renderingMode:` inside the `OUDSImage` construction

> **⚠ Parameter order**: in the active init, `leadingImage:` comes **after** `placeholder:`, `prefix:` and `suffix:`.
> The full order is: `label:`, `text:`, `placeholder:`, `prefix:`, `suffix:`, `leadingImage:`, `trailingAction:`, …
> A mechanical find-and-replace may insert `leadingImage:` immediately after `text:`, placing it **before** `placeholder:` — this produces a compile error or incorrect argument order.
> Always check that `placeholder:` (and `prefix:`/`suffix:` if present) appears before `leadingImage:` in the call site.

**Reason for Change**: Grouping image-related parameters into one `OUDSImage` object aligns `OUDSTextInput` with the same pattern applied to all other OUDS components.

### Renamed `image:` and `leadingImage:` parameters in active initialisers

Following the introduction of `OUDSImage`-based initialisers in the same release, a secondary naming ambiguity was discovered: because the deprecated initialisers keep `icon: Image? = nil` and the new active initialisers had `icon: OUDSImage? = nil`, Swift could not always resolve which overload to call when `nil` was passed (or the parameter was omitted).

To resolve this, the active initialisers have been updated to use a distinct parameter label:
- `icon: OUDSImage?` → `image: OUDSImage?`
- `leadingIcon: OUDSImage?` → `leadingImage: OUDSImage?`

The deprecated initialisers (`icon: Image?`, `leadingIcon: Image?`) are **unchanged**.

**Impact**: Low

**Components affected**:

| Component | Old parameter (active init) | New parameter (active init) |
|---|---|---|
| `OUDSCheckboxItem` | `icon: OUDSImage?` | `image: OUDSImage?` |
| `OUDSCheckboxItemIndeterminate` | `icon: OUDSImage?` | `image: OUDSImage?` |
| `OUDSCheckboxPickerData` | `icon: OUDSImage?` | `image: OUDSImage?` |
| `OUDSRadioItem` | `icon: OUDSImage?` | `image: OUDSImage?` |
| `OUDSRadioPickerData` | `image: OUDSImage?` | unchanged (was already `image:`) — but still subject to residual ambiguity when called without an image argument (see warning below) |
| `OUDSSwitchItem` | `icon: OUDSImage?` | `image: OUDSImage?` |
| `OUDSTextInput` | `leadingIcon: OUDSImage?` | `leadingImage: OUDSImage?` |
| `OUDSLink` | `icon: OUDSImage?` | `image: OUDSImage?` |

**Before**:
```swift
OUDSCheckboxItem("Label", isOn: $isOn, icon: OUDSImage(asset: Image("ic_heart")))
OUDSCheckboxItemIndeterminate("Label", selection: $state, icon: OUDSImage(asset: Image("ic_heart")))
OUDSCheckboxPickerData(tag: "a", label: "Option A", icon: OUDSImage(asset: Image(systemName: "flame")))
OUDSRadioItem("Label", isOn: $isOn, icon: OUDSImage(asset: Image("ic_heart")))
OUDSSwitchItem("Label", isOn: $isOn, icon: OUDSImage(asset: Image("ic_heart")))
OUDSTextInput(label: "Email", text: $text, leadingIcon: OUDSImage(asset: Image(systemName: "envelope")))
OUDSLink(text: "Learn more", icon: OUDSImage(asset: Image("ic_heart")), size: .default) {}
```

**After**:
```swift
OUDSCheckboxItem("Label", isOn: $isOn, image: OUDSImage(asset: Image("ic_heart")))
OUDSCheckboxItemIndeterminate("Label", selection: $state, image: OUDSImage(asset: Image("ic_heart")))
OUDSCheckboxPickerData(tag: "a", label: "Option A", image: OUDSImage(asset: Image(systemName: "flame")))
OUDSRadioItem("Label", isOn: $isOn, image: OUDSImage(asset: Image("ic_heart")))
OUDSSwitchItem("Label", isOn: $isOn, image: OUDSImage(asset: Image("ic_heart")))
OUDSTextInput(label: "Email", text: $text, leadingImage: OUDSImage(asset: Image(systemName: "envelope")))
OUDSLink(text: "Learn more", image: OUDSImage(asset: Image("ic_heart")), size: .default) {}
```

**Required Action**:
1. In any call site using `icon: OUDSImage(…)` on the above components, rename the label to `image:`
2. In any call site using `leadingIcon: OUDSImage(…)` on `OUDSTextInput`, rename to `leadingImage:`
3. Call sites using the deprecated `icon: Image(…)` form are **not affected** — they continue to compile with a deprecation warning

**Reason for Change**: Swift cannot resolve `nil` between `icon: Image? = nil` (deprecated) and `icon: OUDSImage? = nil` (active) when the parameter is omitted, causing a compile-time ambiguity. Using distinct labels (`image:`, `leadingImage:`) removes the ambiguity without breaking the deprecated API.

> **⚠ Residual ambiguity warning**
>
> Even after this rename, a call site that omits the image parameter entirely may still trigger a Swift compile-time ambiguity, because both the deprecated init (e.g. `icon: Image? = nil`) and the active init (e.g. `image: OUDSImage? = nil`) can be invoked with no image argument.
>
> **Symptom**: `error: ambiguous use of 'init(...)'`
>
> **Fix**: Pass the image parameter explicitly as `nil` to force Swift to select the active init:
>
> ```swift
> // ❌ may be ambiguous while deprecated inits coexist:
> OUDSCheckboxItem("Label", isOn: $isOn)
> OUDSRadioItem("Label", isOn: $isOn)
> OUDSRadioPickerData(tag: "a", label: "Option A")
> OUDSSwitchItem("Label", isOn: $isOn)
> OUDSLink(text: "Learn more", size: .default) {}
> OUDSTextInput(label: "Email", text: $text)
>
> // ✅ unambiguous — active init selected:
> // temporary — remove once deprecated inits are gone in v3
> OUDSCheckboxItem("Label", isOn: $isOn, image: nil)
> OUDSRadioItem("Label", isOn: $isOn, image: nil)
> OUDSRadioPickerData(tag: "a", label: "Option A", image: nil) 
> OUDSSwitchItem("Label", isOn: $isOn, image: nil)
> OUDSLink(text: "Learn more", image: nil, size: .default) {}
> OUDSTextInput(label: "Email", text: $text, leadingImage: nil)
> ```
>
> This workaround is only needed until the deprecated initialisers are removed in v3.

### Compatibility

- **Backward Compatibility**: Yes
- **v2.2.0 Support**: None

## v2.0.0 → v2.2.0

### Overview

The `badge` component has been refactored so as to improve maintainability and split responsabilities.
Now there are 3 components instead of 1.

### Before You Begin

#### Prerequisites

- Use version 2.0 or older

### Deprecated badge API

The `OUDSBadge` component is deprecated. Use instead dedicated API.

**Impact**: Medium

**Before (v2.0.0)**:
```swift
// Standard badge (i.e. empty badge)
OUDSBadge(accessibilityLabel: "New feature available", status: .accent, size: .small)

// Count badge
OUDSBadge(count: 9, accessibilityLabel: "9 new messages", status: .negative, size: .large)

// Icon badge
OUDSBadge(status: .info, accessibilityLabel: "Like", size: .medium)
```

**After (v2.1.0)**:
```swift
// Standard badge (i.e. empty badge)
OUDSBadgeStandard(accessibilityLabel: "New feature available", status: .accent, size: .small)

// Count badge
OUDSBadgeCount(9, accessibilityLabel: "9 new messages", status: .negative, size: .large)

// Icon badge
OUDSBadgeIcon(status: .info, accessibilityLabel: "Like", size: .medium)
```

**Required Action**:
- Replace the `OUDSBadge` calls by `OUDSBadgeStandard`, `OUDSBadgeCount` or `OUDSBadgeIcon`

**Reason for Change**: Now in Figma these components have their own versions, configurations and should be split.

## v1.4.0 → v2.0.0

### Overview

Tokens libraries have been updated, with some raw, semantic and components tokens removed or renamed.
API for `action type` of `toolbar item` has been enriched.

### Before You Begin

#### Prerequisites

- Use version 1.4 or older

### Renamed tokens

Some component tokens (badge, bar) and semantic tokens (colors, elevations, size) have been renamed.

**Impact**: High

For colors semantic tokens, "Modal" is now "ModalSheet":

| Old name                                   | New name                             |
|--------------------------------------------|--------------------------------------|
| `repositorySecondaryHigher`                | `repositorySecondaryHigherHigh`      |
| `overlayModalLight`                        | `overlayModalSheetLight`             |
| `overlayModalDark`                         | `overlayModalSheetDark`              |
| `overlayModal`                             | `overlayModalSheet`                  |

For elevation semantic tokens, "Default" is now "Elevated":

| Old name                                   | New name                             |
|--------------------------------------------|--------------------------------------|
| `xDefault`                                 | `xElevated`                          |
| `yDefault`                                 | `yElevated`                          |
| `blurDefault`                              | `blurElevated`                       |
| `spreadDefault`                            | `spreadElevated`                     |
| `colorDefaultLight`                        | `colorElevatedLight`                 |
| `colorDefaultDark`                         | `colorElevatedDark`                  |


For size semantic tokens, the word "Type" has been removed from the name:

| Old name                                   | New name                             |
|--------------------------------------------|--------------------------------------|
| `maxWidthTypeDisplayLargeMobile`           | `maxWidthDisplayLargeMobile`         |
| `maxWidthTypeDisplayLargeTablet`           | `maxWidthDisplayLargeTablet`         |
| `maxWidthTypeDisplayMediumMobile`          | `maxWidthDisplayMediumMobile`        |
| `maxWidthTypeDisplayMediumTablet`          | `maxWidthDisplayMediumTablet`        |
| `maxWidthTypeDisplaySmallMobile`           | `maxWidthDisplaySmallMobile`         |
| `maxWidthTypeDisplaySmallTablet`           | `maxWidthDisplaySmallTablet`         |
| `maxWidthTypeHeadingXlargeMobile`          | `maxWidthHeadingXlargeMobile`        |
| `maxWidthTypeHeadingXlargeTablet`          | `maxWidthHeadingXlargeTablet`        |
| `maxWidthTypeHeadingLargeMobile`           | `maxWidthHeadingLargeMobile`         |
| `maxWidthTypeHeadingLargeTablet`           | `maxWidthHeadingLargeTablet`         |
| `maxWidthTypeHeadingMediumMobile`          | `maxWidthHeadingMediumMobile`        |
| `maxWidthTypeHeadingMediumTablet`          | `maxWidthHeadingMediumTablet`        |
| `maxWidthTypeHeadingSmallMobile`           | `maxWidthHeadingSmallMobile`         |
| `maxWidthTypeHeadingSmallTablet`           | `maxWidthHeadingSmallTablet`         |
| `maxWidthTypeBodyLargeMobile`              | `maxWidthBodyLargeMobile`            |
| `maxWidthTypeBodyLargeTablet`              | `maxWidthBodyLargeTablet`            |
| `maxWidthTypeBodyMediumMobile`             | `maxWidthBodyMediumMobile`           |
| `maxWidthTypeBodyMediumTablet`             | `maxWidthBodyMediumTablet`           |
| `maxWidthTypeBodySmallMobile`              | `maxWidthBodySmallMobile`            |
| `maxWidthTypeBodySmallTablet`              | `maxWidthBodySmallTablet`            |
| `maxWidthTypeLabelXlargeMobile`            | `maxWidthLabelXlargeMobile`          |
| `maxWidthTypeLabelXlargeTablet`            | `maxWidthLabelXlargeTablet`          |
| `maxWidthTypeLabelLargeMobile`             | `maxWidthabelLargeMobile`            |
| `maxWidthTypeLabelLargeTablet`             | `maxWidthLabelLargeTablet`           |
| `maxWidthTypeLabelMediumMobile`            | `maxWidthLabelMediumMobile`          |
| `maxWidthTypeLabelMediumTablet`            | `maxWidthLabelMediumTablet`          |
| `maxWidthTypeLabelSmallMobile`             | `maxWidthLabelSmallMobile`           |
| `maxWidthTypeLabelSmallTablet`             | `maxWidthLabelSmallTablet`           |

For badge component tokens:

| Old name                                   | New name                             |
|--------------------------------------------|--------------------------------------|
| `spaceInset`                               | `spaceInsetMediumLarge`              |

For bar component tokens, "ActiveIndicator" is now "CurrentIndicator":

| Old name                                        | New name                                        |
|-------------------------------------------------|-------------------------------------------------|
| `colorActiveIndicatorCustomSelectedEnabled`     | `colorCurrentIndicatorCustomSelectedEnabled`    |
| `colorActiveIndicatorCustomSelectedHover`       | `colorCurrentIndicatorCustomSelectedHover`      |
| `colorActiveIndicatorCustomSelectedPressed`     | `colorCurrentIndicatorCustomSelectedPressed`    |
| `colorActiveIndicatorCustomSelectedFocus`       | `colorCurrentIndicatorCustomSelectedFocus`      |
| `opacityActiveIndicatorCustom`                  | `opacityCurrentIndicatorCustom`                 |
| `borderRadiusActiveIndicatorCustomTop`          | `borderRadiusCurrentIndicatorCustomTop`         |
| `borderRadiusActiveIndicatorCustomBottom`       | `borderRadiusCurrentIndicatorCustomBottom`      |
| `sizeWidthActiveIndicatorCustomTop`             | `sizeWidthCurrentIndicatorCustomTop`            |
| `sizeWidthActiveIndicatorCustomBottom`          | `sizeWidthCurrentIndicatorCustomBottom`         |
| `sizeWidthActiveIndicatorCustomBottom`          | `sizeWidthCurrentIndicatorCustomBottom`         |
    
**Required Action**:
- Use the new names as explained above

**Reason for Change**: Tokens libraries have been updated in design side

### Removed tokens

Some component tokens (control item, checkbox, radio), semantic tokens (color) and raw tokens (effect, colors) have been removed.
All Sosh raw tokens have been changed.

**Impact**: High

**Required Action**:
- Remove effect raw token `blur160`
- Remove color raw token `opacityGrayLight80800`
- Remove color semantic tokens `actionAccentLight`, `actionAccentDark` and `actionAccent`; use if relevant `colorAccent` bar component tokens
- Remove radio component token `sizeIndicator`; use `theme.controlItem.sizeControlIndicator` instead (renamed `theme.listItem.sizeControlIndicator` since v3.0.0)
- Remove checkbox component token `sizeIndicator`; use `theme.controlItem.sizeControlIndicator` instead (renamed `theme.listItem.sizeControlIndicator` since v3.0.0)
- Remove following control item component tokens: `sizeMaxHeihtAssetsContainer`, `sizeLoader`, `sizeErrorIcon`, `borderRadiusItemOnly`,
`colorBgHover*`, `colorBgFocus*`, `colorBgPressed*`, `colorBgLoading*`, `colorContentLoader*`, `spacePaddingInlineErrorIcon*`
- Remove use of all raw tokens for Sosh and use new ones

**Reason for Change**: Tokens libraries have been updated in design side

### Renamed color charts tokens providers

The tokens provider for charts colors, previously named `charts`, is now named `colorsCharts`.

**Impact**: High

**Required Action**:
- Rename any use of `theme.charts` to `theme.colorsCharts`

**Reason for Change**: Bring more clarity in naming

### Refactor of API for `action type` of `toolbar item`

The `OUDSToolBarItem.ActionType` enum has been updated for the `icon` case.
A new parameter named `badgeType` appeared.

**Impact**: Low

**Required Action**: 
- If you make pattern matching on this case, add a new slot for this parameter.

**Reason for Change**: Manage badge for items with icons in toolbars

### Compatibility

- **Backward Compatibility**: No
- **v1.4.0 Support**: No

## v1.3.0 → v1.4.0

### Overview

Some public `View` extension methods prefixed with `ouds` have been renamed to remove the prefix, aligning with the naming style of typography helpers.
The old methods are deprecated and will be removed in a future major version.
The tab bar component has a new initializer with a binding for the selected tab, deprecating the older one.

### Before You Begin

#### Prerequisites

- Use version 1.3 or older

### Deprecated API

#### Renamed `View` extension methods (deprecated, not removed)

The following `View` extension methods have been deprecated in favor of unprefixed versions.
The old methods still compile with a deprecation warning.

**Impact**: Low

| Deprecated                                   | Replacement                          |
|----------------------------------------------|--------------------------------------|
| `.oudsForegroundStyle(_:)`                   | `.foregroundStyle(_:)`               |
| `.oudsForegroundColor(_:)`                   | `.foregroundColor(_:)`               |
| `.oudsBackground(_:)`                        | `.background(_:)`                    |
| `.oudsAccentColor(_:)`                       | `.accentColor(_:)`                   |
| `.oudsShadow(_:)`                            | `.shadow(_:)`                        |
| `.oudsBorder(style:width:radius:color:)`     | `.border(style:width:radius:color:)` |
| `.oudsColoredSurface(_:)`                    | `.coloredSurface(_:)`                |
| `.oudsGridMargin(_:)`                        | `.gridMargin(_:)`                    |
| `.oudsRequestAccessibleFocus(_:)`            | `.requestAccessibleFocus(_:)`        |
| `.oudsRequestAccessibleFocus(_:for:)`        | `.requestAccessibleFocus(_:for:)`    |
| `.oudsHorizontalDivider(dividerColor:)`      | `.horizontal(color:)`                |
| `.oudsVerticalDivider(color:)`               | `.vertical(color:)`                  |

**Before (v1.3.x)**:
```swift
Text("Hello")
    .oudsForegroundColor(theme.colors.contentDefault)
    .oudsBackground(theme.colors.bgPrimary)
    // Etc.

SomeView()
    .oudsBorder(style: theme.borders.styleDefault,
                width: theme.borders.widthThin,
                radius: theme.borders.radiusMedium,
                color: theme.colors.borderDefault)
    .oudsShadow(theme.elevations.emphasized)
    // Etc.
```

**After (v1.4.0)**:
```swift
Text("Hello")
    .foregroundColor(theme.colors.contentDefault)
    .background(theme.colors.bgPrimary)

SomeView()
    .border(style: theme.borders.styleDefault,
            width: theme.borders.widthThin,
            radius: theme.borders.radiusMedium,
            color: theme.colors.borderDefault)
    .shadow(theme.elevations.emphasized)
```

**Required Action**:
- Replace deprecated `ouds`-prefixed calls with their unprefixed counterparts

**Reason for Change**: User feedback indicated the `ouds` prefix on methods was redundant and verbose given that parameter types are strongly typed OUDS tokens which prevent any ambiguity with native SwiftUI overloads.

#### Deprecated `OUDSTabBar` initializer

The `OUDSTabBar(selected:count:content:)` initializer that accepted a plain `Int` for the initially selected tab is now deprecated.
A new `OUDSTabBar(selectedTab:count:content:)` initializer replaces it, accepting a `Binding<Int>` that is updated whenever the user taps a tab — keeping the parent view in sync with the tab bar selection without any extra code.

**Impact**: Low

**Before (v1.3.x)**:
```swift
// The initial tab is fixed at 0; user interactions are not propagated back.
OUDSTabBar(selected: 0, count: 3) {
    SomeView().tabItem { Label("Home", image: "ic_home") }.tag(0)
    OtherView().tabItem { Label("Search", image: "ic_search") }.tag(1)
    LastView().tabItem { Label("Profile", image: "ic_profile") }.tag(2)
}
```

**After (v1.4.0)**:
```swift
// Declare a @State to hold the selected tab index.
@State private var selectedTab = 0

// Pass it as a Binding: the tab bar updates selectedTab when the user taps a tab,
// and programmatically changing selectedTab switches the displayed tab.
OUDSTabBar(selectedTab: $selectedTab, count: 3) {
    SomeView().tabItem { Label("Home", image: "ic_home") }.tag(0)
    OtherView().tabItem { Label("Search", image: "ic_search") }.tag(1)
    LastView().tabItem { Label("Profile", image: "ic_profile") }.tag(2)
}
```

**Required Action**:
- Replace `OUDSTabBar(selected:count:content:)` calls with `OUDSTabBar(selectedTab:count:content:)`
- Declare a `@State private var selectedTab: Int` (or use an existing state/binding) and pass it as `$selectedTab`
- Remove any manual workaround you may have used to track or drive tab selection from outside the component

**Reason for Change**: The original initializer only accepted a one-time initial value (`Int`) with no way to observe or control the selected tab from outside the component.
The new initializer uses a `Binding<Int>` so the selected tab is always in sync with the parent view: user taps update the binding, and external state changes switch the visible tab.

### Compatibility

- **Backward Compatibility**: Yes
- **v1.3.0 Support**:  Until release of next minor version

## v1.2.0 → v1.3.0

### Overview

The design team confirms that any logic related to grids, gutters and spacings are related to the horizontal size class.
Thus existence of `oudsVerticalSizeClass`, used nowhere, is a non-sense; this property has been removed.

### Before You Begin

#### Prerequisites

- Use version 1.2 or older

### Breaking Changes

#### 1. Removal of `oudsVerticalSizeClass`

**Impact**: Low

**Before (v1.x)**:
```swift
@Environment(\.oudsVerticalSizeClass) var sizeClass // Or any other name for property
```

**After (v1.3.0)**:
```swift
// Property removed
```

**Required Action**:
- Remove us of `oudsVerticalSizeClass` environment object

**Reason for Change**: Not used, not relevant, must not be considered even if design side

**Note**: This property comes back with v1.4.0 as some users still used it

#### 2. Rename of OUDSBulletList.UnorderedIcon` to `OUDSBulletList.UnorderedAsset`

**Impact**: Low

**Before (v1.x)**:
```swift
var someIconForBulletList: OUDSBulletList.UnorderedIcon {
    .free(someImage)
}
```

**After (v1.3.0)**:
```swift
var someIconForBulletList: OUDSBulletList.UnorderedAsset {
    .icon(someImage)
}
```

**Required Action**:
- Rename any use of `OUDSBulletList.UnorderedIcon` to `OUDSBulletList.UnorderedAsset`
- Case `.free` must be replaced by `.icon`

**Reason for Change**: "asset" word has a better meaning than "icon", and is aligned with Android OUDS library API

### Compatibility

- **Backward Compatibility**: No
- **v1.2.0 Support**:  Until release of next minor version

## v1.1.0 → v1.2.0

### Overview

The *Orange Business Tools* theme has been renamed by the design team to *Orange Compact*
Thus the theme name is more accurate and does not have ambiguity anymore with Orange Business company.

### Before You Begin

#### Prerequisites

- Use version 1.x

### Breaking Changes

#### 1. Rename of Swift package product

**Impact**: High

**Before (v1.x)**:
```swift
import OUDSThemeOrangeBusinessTools
```

**After (v1.2.0)**:
```swift
import OUDSThemeOrangeCompact
```

**Required Action**:
- If you use individual imports, rename the name of the Swift Package product from `OUDSThemeOrangeCompact` to `OUDSThemeOrangeCompact`

**Reason for Change**: Use more accurate name for the theme

#### 2. Rename of the theme

**Impact**: High

**Before (v1.x)**:
```swift
OrangeBusinessToolsTheme()
```

**After (v1.2.0)**:
```swift
OrangeCompactTheme()
```

**Required Action**:
- If you instanciated `OrangeCompactTheme` object, use instead `OrangeCompactTheme` name

**Reason for Change**: Use more accurate name for the theme

#### 3. Change any use of "OrangeCompact"

**Impact**: High

**Required Action**:
- Wherever you use the name "OrangeBusinessTools" (whatever the case or the style), in documentation, tests or source code, replace instead by "OrangeCompact"

**Reason for Change**: Use more accurate name for the theme

### Compatibility

- **Backward Compatibility**: No
- **v1.1.0 Support**:  Until release of next minor version

## v1.0.0 → v1.1.0

### Overview

Some "multiple" object tokens have been renamed from plural form to singular form.
Component tokens of button for borders have been shortened.

### Before You Begin

#### Prerequisites

- Use version 1.0.0

### Breaking Changes

#### 1. Rename of "multiple" objects

**Impact**: High

**Before (v1.0.0)**:
```swift
// Old namings of objects
MultipleElevationCompositeRawTokens
MultipleColorSemanticTokens
MultipleFontCompositeSemanticTokens
MultipleFontLetterSpacingSemanticTokens
MultipleFontLineHeightSemanticTokens
MultipleFontSizeSemanticTokens
MultipleSizeSemanticTokens
MultipleSpaceSemanticTokens
```

**After (v1.1.0)**:
```swift
// Use new namings without final 's'
MultipleElevationCompositeRawToken
MultipleColorSemanticToken
MultipleFontCompositeSemanticToken
MultipleFontLetterSpacingSemanticToken
MultipleFontLineHeightSemanticToken
MultipleFontSizeSemanticToken
MultipleSizeSemanticToken
MultipleSpaceSemanticToken
```

**Required Action**:
- Step 1: Rename all `MultipleColorSemanticTokens` uses to `MultipleColorSemanticToken`
- Step 2: Rename all `MultipleElevationCompositeRawTokens` uses to `MultipleElevationCompositeRawToken`
- Step 3: Rename all `MultipleFontCompositeSemanticTokens` uses to `MultipleFontCompositeSemanticToken`
- Step 4: Rename all `MultipleFontLetterSpacingSemanticTokens` uses to `MultipleFontLetterSpacingSemanticToken`
- Step 5: Rename all `MultipleFontLineHeightSemanticTokens` uses to `MultipleFontLineHeightSemanticToken`
- Step 6: Rename all `MultipleFontSizeSemanticTokens` uses to `MultipleFontSizeSemanticToken`
- Step 7: Rename all `MultipleSizeSemanticTokens` uses to `MultipleSizeSemanticToken`
- Step 8: Rename all `MultipleSpaceSemanticTokens` uses to `MultipleSpaceSemanticToken`

**Reason for Change**: Bring consistency between objects exposed by the API; plural form is not correct

#### 2. Rename of component tokens of button for border

**Impact**: High
    
**Before (v1.0.0)**:
```swift
// Old namings of objects
buttonBorderRadiusDefault
buttonBorderRadiusRounded
buttonBorderRadiusSocial
buttonBorderWidthDefault 
buttonBorderWidthDefaultInteraction
buttonBorderWidthDefaultInteractionMono
```

**After (v1.1.0)**:
```swift
// Use new namings without 'button' prefix
borderRadiusDefault
borderRadiusRounded
borderRadiusSocial
borderWidthDefault 
borderWidthDefaultInteraction
borderWidthDefaultInteractionMono
```

**Required Action**:
- Step 1: Rename all `buttonBorderRadiusDefault` uses to `borderRadiusDefault`
- Step 2: Rename all `buttonBorderRadiusRounded` uses to `borderRadiusRounded`
- Step 3: Rename all `buttonBorderRadiusSocial` uses to `borderRadiusSocial`
- Step 4: Rename all `buttonBorderWidthDefault` uses to `borderWidthDefault`
- Step 5: Rename all `buttonBorderWidthDefaultInteraction` uses to `buttonBorderWidthDefaultInteraction`
- Step 6: Rename all `buttonBorderWidthDefaultInteractionMono` uses to `borderWidthDefaultInteractionMono`

**Reason for Change**: Tokens names must be shortened and must not repeat the component name

### Compatibility

- **Backward Compatibility**: No
- **v1.0.0 Support**:  Until release of version v1.1.0

### Additional Resources

- [Full Changelog](https://github.com/Orange-OpenSource/ouds-ios/compare/1.0.0...1.1.0)

## Support

If you encounter issues:
- [Open an issue](https://github.com/Orange-OpenSource/ouds-ios/issues)
