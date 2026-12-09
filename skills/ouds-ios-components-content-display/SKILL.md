---
name: ouds-ios-components-content-display
description: Usage and code examples for OUDS iOS Content Display components — OUDSCard and OUDSActionCard (styles, backgrounds, interaction states, skeleton and loader), and OUDSBulletList (unordered, ordered, nested items, raw / localized / rich text). Load the ouds-ios-framework-usage skill first for imports, themes, and shared rules.
license: MIT
---

# OUDS Content Display components

> Prerequisite: load `ouds-ios-framework-usage` first for imports, themes and shared rules.

## OUDSBulletList

Since v4.0.0, unordered bullets use the brand color by default (`isBranded: true`), including when `type:` is omitted. Pass `.unordered(isBranded: false)` as `type:` or `subListType:` to keep unbranded bullets. Ordered lists are unchanged.

```swift
OUDSBulletList {
    OUDSBulletList.Item("Label 1")
    OUDSBulletList.Item("Label 2")
}

OUDSBulletList(type: .unordered(isBranded: false)) {
    OUDSBulletList.Item("Unbranded bullet")
}

OUDSBulletList(type: .ordered) {
    OUDSBulletList.Item("Label 1") { OUDSBulletList.Item("Label 1.1") }
}

// Item text is an OUDSTextualContent: raw (string literal), localized or rich
OUDSBulletList {
    OUDSBulletList.Item("Raw text")
    OUDSBulletList.Item(.localized("item_label", bundle: Bundle.module))
    OUDSBulletList.Item(.rich(AttributedString(…)))
}
```

## Cards (since OUDS 4.0.0)

- Use `OUDSCard(style:content:)` when the card itself isn't interactive. It can contain separate controls, such as a button or a link.
- Use `OUDSActionCard(style:loader:action:content:)` when activating the whole card triggers one action. It is already a button: don't wrap it in another button or put independent controls in its content.
- Both cards take a SwiftUI `@ViewBuilder`. They style and clip the content, but you supply its layout and padding. Use the examples below inside a view with `import SwiftUI` and `import OUDSSwiftUI`.
- Both cards use `theme.tuning.hasRoundedCardItems` for their corners, not `hasRoundedButtons`. The same flag applies to list items using a card style.

### Shared styles (`OUDSCardStyle`)

| Style | Behavior |
| --- | --- |
| `.outlined` | Adds a border without applying a background fill. |
| `.filled(hasDivider: false, useDefaultBackground: true)` | Uses a themed background by default. `hasDivider: true` draws a divider along the bottom edge, not between content views. Use `useDefaultBackground: false` to supply a background inside the content builder; the action-card loader still uses a themed loading background. |
| `.elevated(useAlternativeBackground: false, onBackground: .coloredSurface)` | Adds a shadow instead of a border. `useAlternativeBackground` changes the card's fill; `onBackground` describes the surface behind the card. |

```swift
OUDSCard(style: .outlined) {
    Text("Plan details")
        .padding()
}

OUDSCard(style: .filled(hasDivider: true)) {
    Text("Data allowance: 20 GB")
        .padding()
}
```

### Elevated cards and their parent background

Keep `onBackground: .coloredSurface` (the default) inside `OUDSColoredSurface`. The card recognizes `onBgPrimary`, `onBgSecondary`, `onBgTertiary`, `onBgInverseLow`, `onBgInverseHigh`, and `onOverlaySurface`. With no recognized colored surface, it uses the primary background as its reference.

If the parent sets its own background, pass the matching case: `.primary`, `.secondary`, `.tertiary`, `.inverseLow`, or `.inverseHigh`. `onBackground` doesn't paint the parent view. The API also exposes `.modalSheet`, which still relies on the deprecated modal-sheet color; for a themed overlay surface, prefer `OUDSColoredSurface(color: theme.colorModes.onOverlaySurface)` with the default `onBackground`.

```swift
struct ElevatedCardExamples: View {
    @Environment(\.theme) private var theme

    var body: some View {
        VStack {
            OUDSColoredSurface(color: theme.colorModes.onBgSecondary) {
                OUDSCard(style: .elevated()) {
                    Text("Plan details")
                        .padding()
                }
            }

            VStack {
                OUDSCard(style: .elevated(useAlternativeBackground: true, onBackground: .secondary)) {
                    Text("Data usage")
                        .padding()
                }
            }
            .padding()
            .background(theme.colors.bgSecondary)
        }
    }
}
```

### `OUDSActionCard`: action and interaction state

The `content` closure receives an `OUDSButtonInteractionState`. Use it if your content needs to react to `.enabled`, `.hover`, `.pressed`, or `.disabled`, or write `{ _ in ... }` if it doesn't. Give the button a label that describes its action; add an explicit accessibility label if the content alone doesn't convey it.

```swift
OUDSActionCard(style: .filled(), action: openPlanDetails) { _ in
    Text("View plan details")
        .padding()
}
```

### Disabled, skeleton, and loading

- `.disabled(_:)` applies disabled styling to both card types and prevents the action card from activating.
- `.showSkeleton(isVisible:)` shows a placeholder on either card while content is unavailable. An action card does not run its action while the skeleton is visible.
- `loader:` is available only on `OUDSActionCard`. Pass `nil` to show the content, `OUDSActionCardLoader()` for an indeterminate spinner, or `OUDSActionCardLoader(progress: 0.75)` for determinate progress (`0...1`). The loader hides the content without removing it from the layout and disables activation while present. VoiceOver reads the localized loading label, the percentage when available, and the button's disabled state. No additional `.disabled(isLoading)` or loading accessibility label is needed.

```swift
OUDSCard(style: .filled()) {
    Text("Data usage")
        .padding()
}
.showSkeleton(isVisible: isFetchingUsage)

OUDSActionCard(
    style: .filled(),
    loader: isDownloading ? OUDSActionCardLoader(progress: downloadProgress) : nil,
    action: startDownload
) { _ in
    Text("Download bill")
        .padding()
}
```

In this example, `downloadProgress` is an optional `Double`: keep it `nil` until the download can report progress.
