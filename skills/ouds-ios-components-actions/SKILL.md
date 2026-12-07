---
name: ouds-ios-components-actions
description: Usage and code examples for OUDS iOS Action components — OUDSButton (text, icon, and loading state) and OUDSIntentButton (App Intent for widgets and Live Activities). Load the ouds-ios-framework-usage skill first for imports, themes, tokens, and image rules.
license: MIT
---

# OUDS Actions components

> Prerequisite: load `ouds-ios-framework-usage` first for imports, themes,
> token usage and image rules (`OUDSImage`, `// swiftlint:disable:next accessibility_label_for_image`).

## OUDSButton

```swift
OUDSButton(text: "Label", appearance: .default) {}
OUDSButton(text: "Label", appearance: .default, style: .loading()) {}
OUDSButton(text: "Label", image: OUDSImage(asset: Image("ic")), appearance: .default, size: .small) {}
// Icon only: the accessibility label is given to the OUDSImage
OUDSButton(image: OUDSImage(asset: Image("ic"), accessibilityLabel: "Label"), size: .small) {}
// LocalizedStringKey:
OUDSButton(LocalizedStringKey("button_label"), bundle: Bundle.module, appearance: .default) {}
```

## OUDSIntentButton

For interactive widgets and Live Activities, use `OUDSIntentButton` with a required `intent:` rather than `OUDSButton` with an action closure. The intent's localized `title` supplies the text and accessibility label, even when only an icon is shown. No text parameter or action closure is accepted.

The component is available on iOS / iPadOS 17+, macOS 14+, tvOS 17+, watchOS 11+, and visionOS 1+. Guard its use with `#available` when targeting older OS versions. Widget and Live Activity availability also depends on the platform and deployment target.

```swift
import AppIntents
import OUDSSwiftUI
import SwiftUI

@available(iOS 17, macOS 14, visionOS 1, watchOS 11, tvOS 17, *)
struct RefreshIntent: AppIntent {
    static var title: LocalizedStringResource = "Refresh"

    func perform() async throws -> some IntentResult {
        // Perform the refresh here.
        return .result()
    }
}

// In a view or widget body on a supported OS:
let refreshIcon = OUDSImage(asset: Image(decorative: "ic_refresh"))
OUDSIntentButton(intent: RefreshIntent())
OUDSIntentButton(image: refreshIcon, appearance: .strong, isFullWidth: true, intent: RefreshIntent())
OUDSIntentButton(iconOnly: refreshIcon, size: .small, intent: RefreshIntent())
```

The `appearance`, `style`, `size`, and `isFullWidth` options match `OUDSButton`. As with closure-based buttons, loading buttons are disabled; an intent button is also disabled while its skeleton is displayed. The intent must be configured for the widget or Live Activity target according to Apple's App Intents and WidgetKit requirements.
