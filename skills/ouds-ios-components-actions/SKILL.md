---
name: ouds-ios-components-actions
description: Usage and code examples for OUDS iOS Action components — OUDSButton (text, icon, loading state, text+icon, icon-only with accessibility label, AppIntent for widgets and Live Activities). Load the ouds-ios-framework-usage skill first for imports, themes, tokens, and image rules.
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

### App Intent

For interactive widgets and Live Activities, use a dedicated `intent:` initializer instead of an action closure. The intent is required and the initializer does not accept an action closure. The existing closure-based initializers remain unchanged.

These initializers are available on iOS / iPadOS 17+, macOS 14+, tvOS 17+, watchOS 11+, and visionOS 1+. Guard their use with `#available` when targeting older OS versions. Widget and Live Activity availability also depends on the platform and deployment target.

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
OUDSButton(text: "Refresh", intent: RefreshIntent())
OUDSButton(LocalizedStringKey("refresh_button"), bundle: Bundle.main, intent: RefreshIntent())
OUDSButton(text: "Refresh", image: OUDSImage(asset: Image(decorative: "ic_refresh")), intent: RefreshIntent())
OUDSButton(LocalizedStringKey("refresh_button"), image: OUDSImage(asset: Image(decorative: "ic_refresh")), intent: RefreshIntent())
OUDSButton(image: OUDSImage(asset: Image(decorative: "ic_refresh"), accessibilityLabel: "Refresh"), intent: RefreshIntent())
```

As with closure-based buttons, loading buttons are disabled; an intent button is also disabled while its skeleton is displayed. The intent must be configured for the widget or Live Activity target according to Apple's App Intents and WidgetKit requirements.
