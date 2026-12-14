# Actions

@Metadata {
    @PageImage(purpose: icon, source: "ic_folder_categories")
    @PageImage(purpose: card, source: "ic_folder_categories")
}

Some components can be used for **actions**.

## Overview

### Buttons

@TabNavigator {
    @Tab("Orange") {
        ![A button component in light and dark modes with Orange theme](component_button_Orange)
    }
    @Tab("Orange Compact") {
        ![A button component in light and dark modes with Orange Compact theme](component_button_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A button component in light and dark modes with Sosh theme](component_button_Sosh)
    }
    @Tab("Wireframe") {
        ![A button component in light and dark modes with Wireframe theme](component_button_Wireframe)
    }
}

The ``OUDSButton`` proposes layout with text only, icon only or text and icon. 
Four hierarchies are proposed for all layouts: *default*, *strong*, *minimal* and *negative*.
Two style are available: *default* and *loading*.
If button is placed on colored surface using `OUDSColoredSurface`, the default colors (content, background and border) are automatically adjusted to switch to monochrom.
A button with `OUDSButton.Appearance.Negative` appearance is not allowed as a direct or indirect child of an `OUDSColoredSurface`.
Two sizes are available: *default* and *small*.

```swift
    // Icon only with default appearance
    OUDSButton(image: OUDSImage(asset: Image("ic_heart")), accessibilityLabel: "Like", appearance: .default) { /* the action to process */ }

    // Text only with negative appearance
    OUDSButton(text: "Delete", appearance: .negative, size: .small) {}
    
    // The same button (text only) with loading style (indeterminate process)
    OUDSButton(text: "Delete", style: .loading(), size: .small) {}
    
    // The same button (text only) with loading style (progress at 75 %)
    OUDSButton(text: "Delete", style: .loading(progress: 0.75), size: .small) {}
```

For accessibility reasons, if the user in the system settings toggles the option to reduce the animations, the loading indicator will be frozen to be more comfortable for the user.

For ecodesign reasons, if the user toggles the low power mode, the loading indicator will be frozen to prevent the CPU to work and waste energy.

### App Intent buttons

Use ``OUDSIntentButton`` to run an App Intent instead of an action closure, for example in an interactive widget or Live Activity. The button uses the intent's localized `title` as its text and accessibility label. In the icon-only layout, the title is still used for accessibility.

```swift
OUDSIntentButton(intent: RefreshIntent())
OUDSIntentButton(image: refreshIcon, appearance: .strong, intent: RefreshIntent())
OUDSIntentButton(iconOnly: refreshIcon, size: .small, intent: RefreshIntent())
```

The button has the same appearance, style, size, and full-width options as ``OUDSButton``. It is disabled while loading or while its skeleton is displayed.
