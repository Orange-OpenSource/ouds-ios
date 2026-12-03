---
name: ouds-ios-components-content-display
description: Usage and code examples for OUDS iOS Content Display components — OUDSBulletList (unordered, ordered, nested items, raw / localized / rich `OUDSTextualContent` texts). Load the ouds-ios-framework-usage skill first for imports, themes, and shared rules.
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

## OUDSCard

```
// Outlined Card style
OUDSCard(style: .outlined) {
    CardContent()
}

// Filled card with divider and backgroud
OUDSCard(style: .filled(divider: true, useBackground: true)) {
    CardContent()
}
 
// Elevated card with aleternative background onBgPrimary color using OUDSColoredSurface
OUDSColoredSurface(color: theme.colorModes.onBgPrimary) {
   OUDSCard(style: .elevated(useAleternativeBackground: true)) {
      CardContent()
   }
}

// Elevated card with aleternative background onBgPrimary color on parent view
VStack {
   OUDSCard(style: .elevated(useAleternativeBackground: true, onBackground: .primary)) {
      CardContent()
   }
}
.background(theme.colors.bgPrimary)
```

## OUDSActionCard

// ActionCard with filled style (action  called when clicked)
OUDSActionCard(style: .filled()) {
    // Do your staff here
} content: {
    CardContent()
}
```
