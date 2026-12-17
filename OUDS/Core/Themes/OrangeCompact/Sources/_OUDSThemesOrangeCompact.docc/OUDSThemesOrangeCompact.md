# ``OUDSThemesOrangeCompact``

@Metadata {
    @PageImage(purpose: icon, source: "ic_theme_orangecompact")
    @DisplayName("Theme Orange Compact", style: symbol)
    @TitleHeading("Library")
}
<!-- 
Do not add @PageImage(purpose: card) because not managed for landing page of online doc.
See https://github.com/swiftlang/swift-docc/issues/1283
-->

The Orange Compact theme is dedicated to applications with strong dimensions constraints.

## Overview

<!-- NOTE: Do not forget to update tokens version -->
```
🧬 Theme version: 2.10.0
```

Some products may have heavy and very rich user interfaces with a lot of components and elements to display and
with which users can interact. Thus for such products there are specific constraints of dimensions, spaces and sizes.
That is the reason why this theme exists.

> Note: This theme is related to Orange theme module to use some raw tokens of colors.

> Note: It contains also colors dedicated to charts.

> Important: The Orange Compact theme is read only: it cannot be suclassed or derivated.

## How to use the theme

You can use ``OrangeCompactTheme`` directly. To use the ``OrangeCompactTheme`` without further modifications, you will have to use the `OUDSThemeableView` for your root view and give it an instance of ``OrangeCompactTheme``. Keep in mind the themes are *Swift class objects* and can be heavy, so you may use only as instance as singleton and not store any properties.

```swift
@main
struct YourApp: App {
    var body: some Scene {
        WindowGroup {
            OUDSThemeableView(theme: OrangeCompactTheme()) {
                // Your root view
            }
        }
    }
}
```

Then, in your views, you can simply use the theme through an environment variable to get the tokens:

```swift
struct SomeView: View {

    // Get OUDS environment variable for theme thanks to themeable view
    @Environment(\.theme) var theme
    
    var body: some View {
        
        // Use the theme to retrieve the tokens
        // For spaces: theme.spaces
        // For sizes: theme.sizes
        // For borders: theme.borders
        // For elevations: theme.elevations
        // For opacities: theme.opacities
        // For colors: theme.colors
        // For button configuration: theme.button
        // For link configuration: theme.link
        // Etc.
    }
}
```

This theme embeds and registers the fonts for the `Orange Compact` theme, you just need to use the theme object as is.

## Tunable theme

The theme can be tuned with `Tuning` object to give at init.
Some tuning object exists.

```swift
// Define your theme tuning
let tuning = Tuning(hasRoundedAlerts: true,
                    hasRoundedButtons: true,
                    hasRoundedCardItems: true,
                    hasRoundedChatInputs: true,
                    hasRoundedInputs: true,
                    hasRoundedModals: true,
                    hasRoundedProgressIndicators: true)

// Apply it to your theme
let theme = OrangeCompactTheme(tuning: tuning)

// Or apply predefined tunings
let orangeFranceTheme = OrangeCompactTheme(tuning: Tuning.OrangeFrance)
let orangeBusinessTheme = OrangeCompactTheme(tuning: Tuning.OrangeBusiness)
let maxitTheme = OrangeCompactTheme(tuning: Tuning.MaxIt)
```

A default tuning is applied for this theme:

Tunable elements                    | Default values                          
----------------------------------- | ------------------------------------- 
rounded corners alerts              | ✅ true
rounded corners buttons             | ✅ true
rounded corners cards               | ✅ true
rounded corners chat inputs         | ❌ false
rounded corners inputs              | ✅ true
rounded corners modals              | ✅ true
rounded corners progress indicators | ✅ true

## Typography

### Helvetica Neue

The Orange theme uses *Helvetica Neue* typography. This font is already available through iOS.
It is possible to use another typography, by the ones recommended are the ones defined in tokens.

```swift
// The three following instanciations are the same
let theme = OrangeCompactTheme()
let theme = OrangeCompactTheme(fontFamily: OrangeBrandFontRawTokens.familyBrandDefault)
let theme = OrangeCompactTheme(fontFamily: "HelveticaNeue") // Which is PostScript name of the font

// This instanciation won't work as the font family is not recognised
let theme = OrangeCompactTheme(fontFamily: "Helvetica Neue")
```

### Other fonts

However if, in very particular cases, you need to use another font family, you can try using it by changing the value in the theme init.

```swift
// Supposing you want to use another font:
// - like the Luciole font (https://luciole-vision.com/) (very good for accessibility)
// - or the Roboto font (https://fonts.google.com/specimen/Roboto) (to support cyrillic alphabet)
// - or Helvetica Neue Arabic (for the Arabic alphabet, in a Helvetica style)
// 1. Add the TTF files in your project
    
// 2. Register the fonts with, for example, the function below
private func registerFonts() {
    let fonts = Bundle.main.urls(forResourcesWithExtension: "ttf", subdirectory: nil)
    fonts?.forEach { CTFontManagerRegisterFontsForURL($0 as CFURL, .process, nil) }
}

// 3. At theme init, given the font family name, add it to the theme.
// Keep in mind that it might not work because PostScript name is used combining
// font family name and font weight.
// For Luciole font, use "Luciole", for Roboto font, use "Roboto", etc.
let theme = OrangeCompactTheme(family: theFontFamilyNameInPostScript)
```

> Note: Specific rules to compute PostScript value are defined in `PostScriptFontNamesMap.swift`

> Tip: If your font family is not well managed, you can [send an issue and explain your needs](https://github.com/Orange-OpenSource/ouds-ios/issues)

> Important: For production products and official tools, *Helvetica Neue* is preferred and should be used

> Tip: If for your needs Helvetica Neue is not relevant (because does not support cyrilic, or not enough accessible, or not aligned with your needs), [feel free to open a discussion](https://github.com/Orange-OpenSource/ouds-ios/discussions)

> Caution: For ecodesign principles you should challenge the use of fonts because they can increase the needed storage of your apps

> Important: Always check the license and terms of uses of the font your are using (distribution, hsoting, usage for comemrcial things, etc.)

## How to enrich the theme

You cannot derivate the *Orange Compact* theme.

## How it looks like
<!-- Use online images because stored in another Swift Package library and do not want to replicate assets -->

### Actions

#### Buttons

![A button component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_button_OrangeCompact.png)

### Content display

#### Bullet list

![A bullet list component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_bullet_list_OrangeCompact.png)

#### Card

![A card component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_card_OrangeCompact.png)

### Controls

#### Checkboxes

@TabNavigator {
    @Tab("Checkbox") {
        ![A checkbox component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_checkbox_OrangeCompact.png)        
    }
    @Tab("Checkbox item") {
        ![A checkbox item component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_checkboxItem_OrangeCompact.png)
    }
}
<!-- Maybe not relevant to display checkbox picker -->

#### Chips

@TabNavigator {
    @Tab("Filter chip") {
        ![A filter chip component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_filterChip_OrangeCompact.png)        
    }
    @Tab("Suggestion chip") {
        ![A suggestion chip component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_suggestionChip_OrangeCompact.png)
    }
}
<!-- Maybe not relevant to display chip picker -->

#### Password input

![A password input component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_passwordInput_OrangeCompact.png)

#### Pin code input

![A pin code input component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_pinCodeInput_OrangeCompact.png)

#### Radios

@TabNavigator {
    @Tab("Radio") {
        ![A radio button component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_radio_OrangeCompact.png)        
    }
    @Tab("Radio item") {
        ![A radio item component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_radioItem_OrangeCompact.png)
    }
}
<!-- Maybe not relevant to display radio picker -->

#### Switches

@TabNavigator {
    @Tab("Switch") {
        ![A switch component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_switch_OrangeCompact.png)        
    }
    @Tab("Switch item") {
        ![A switch item component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_switchItem_OrangeCompact.png)
    }
}

#### Text area

![A text area component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_textArea_OrangeCompact.png)

#### Text input

![A text input component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_textInput_OrangeCompact.png)

### Dialogs

#### Alert banner

![An alert banner component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_alertBanner_OrangeCompact.png)

#### Alert message

![An alert message component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_alertMessage_OrangeCompact.png)

#### Inline alert

![An inline alert component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_inlineAlert_OrangeCompact.png)

### Foundations

#### Typography

![A typography component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_typography_heading_OrangeCompact.png)

### Indicators

#### Badge

@TabNavigator {
    @Tab("Badge standard") {
        ![A badge standard component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_badge_OrangeCompact.png)
    }
    @Tab("Badge count") {
        ![A badge count component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_badgeCount_OrangeCompact.png)
    }
    @Tab("Badge icon") {
        ![A badge icon component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_badgeIcon_OrangeCompact.png)
    }
}

#### Progress indicator

@TabNavigator {
    @Tab("Circular") {
        ![A circular progress indicator component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_progress_indicator_circular_OrangeCompact.png)
    }
    @Tab("Linear") {
        ![A linear progress indicator component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_progress_indicator_linear_OrangeCompact.png)
    }
}

#### Skeleton

![A skeleton component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_skeleton_OrangeCompact.png)

#### Tags

@TabNavigator {
    @Tab("Tag") {
        ![A tag component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_tag_OrangeCompact.png)        
    }
    @Tab("Categorical Tag") {
        ![A categorical tag component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_categoricalTag_OrangeCompact.png)        
    }
    @Tab("Input tag") {
        ![An input tag component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_inputTag_OrangeCompact.png)
    }
}

### Layouts

#### Colored surface

![A colored surface component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_coloredSurface_OrangeCompact.png)

#### Dividers

@TabNavigator {
    @Tab("Horizontal divider") {
        ![An horizontal divider component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_horizontalDivider_OrangeCompact.png)
    }
    @Tab("Vertical divider") {
        ![A vertical divider component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_verticalDivider_OrangeCompact.png)
    }
}

### Navigations

#### Link

![A link component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_link_OrangeCompact.png)

#### List item

@TabNavigator {
    @Tab("Action") {
        ![An action list item component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_action_list_item_OrangeCompact.png)
    }
    @Tab("Static") {
        ![A static list item component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_static_list_item_OrangeCompact.png)
    }
    @Tab("Navigation") {
        ![A navigation list item component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_navigation_list_item_OrangeCompact.png)
    }
}

#### Tabs

@TabNavigator {
    @Tab("Line") {
        ![Line tabs in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_line_tabs_OrangeCompact.png)
    }
    @Tab("Contained") {
        ![Contained tabs in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_contained_tabs_OrangeCompact.png)
    }
}

#### Tab bar

@TabNavigator {
    @Tab("With Liquid Glass") {
        ![A tab component in light mode with Orange Compact theme and Liquid Glass](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_tabBar_LiquidGlass_OrangeCompact_light.png)
    }
    @Tab("Without Liquid Glass") {
        ![A tab component in light mode with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_tabBar_OrangeCompact_light.png)
    }
}

#### Tool bar

@TabNavigator {
    @Tab("Top") {
        ![A top tool bar component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_toolBarTop_OrangeCompact_light.png)
    }
    @Tab("Bottom") {
        ![A bottom tool bar component in light and dark modes with Orange Compact theme](https://ios.unified-design-system.orange.com/images/OUDSComponents/component_toolBarBottom_OrangeCompact_light.png)

    }
}

## Topics

### Group

- ``OrangeCompactTheme``
