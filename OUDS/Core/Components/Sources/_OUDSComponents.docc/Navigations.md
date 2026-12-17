# Navigations

@Metadata {
    @PageImage(purpose: icon, source: "ic_folder_categories")
    @PageImage(purpose: card, source: "ic_folder_categories")
}

Some components can be used for **navigation**.

## Overview

### Tabs

@TabNavigator {
    @Tab("Orange") {
        ![A line tabs component in light and dark modes with Orange theme](component_line_tabs_Orange)
    }
    @Tab("Orange Compact") {
        ![A line tabs component in light and dark modes with Orange Compact theme](component_line_tabs_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A line tabs component in light and dark modes with Sosh theme](component_line_tabs_Sosh)
    }
    @Tab("Wireframe") {
        ![A line tabs component in light and dark modes with Wireframe theme](component_line_tabs_Wireframe)
    }
}

@TabNavigator {
    @Tab("Orange") {
        ![A contained tabs component in light and dark modes with Orange theme](component_contained_tabs_Orange)
    }
    @Tab("Orange Compact") {
        ![A contained tabs component in light and dark modes with Orange Compact theme](component_contained_tabs_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A contained tabs component in light and dark modes with Sosh theme](component_contained_tabs_Sosh)
    }
    @Tab("Wireframe") {
        ![A contained tabs component in light and dark modes with Wireframe theme](component_contained_tabs_Wireframe)
    }
}


Use ``OUDSLineTabs`` or ``OUDSContainedTabs`` to switch between related sections inside a screen. 
Both share ``OUDSTabItem`` and a typed selection binding.
See <doc:Tabs> for illustrations, configuration, accessibility and examples.

```swift
@State private var section = 0

OUDSLineTabs(selection: $section) {
    OUDSTabItem(tag: 0, label: "Tab 1")
    OUDSTabItem(tag: 1, label: "Tab 2")
    OUDSTabItem(tag: 2, label: "Tab 3")
}

OUDSContainedTabs(selection: $section) {
    OUDSTabItem(tag: 0, label: "Tab 1")
    OUDSTabItem(tag: 1, label: "Tab 2")
    OUDSTabItem(tag: 2, label: "Tab 3")
}    
```

### Links

@TabNavigator {
    @Tab("Orange") {
        ![A link component in light and dark modes with Orange theme](component_link_Orange)
    }
    @Tab("Orange Compact") {
        ![A link component in light and dark modes with Orange Compact theme](component_link_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A link component in light and dark modes with Sosh theme](component_link_Sosh)
    }
    @Tab("Wireframe") {
        ![A link component in light and dark modes with Wireframe theme](component_link_Wireframe)
    }
}

The ``OUDSLink`` proposes layout with text only or text with icon.
It also proposes layout to navigate forward, backward and outside the app.
The link can be displayed in `small` or `default` size.

```swift        
// Text in small size, with next indicator
OUDSLink(text: "Feedback", indicator: .next, size: .small) { /* the action to process */ }

// Text and icon in default size
OUDSLink(text: "Feedback", image: OUDSImage(asset: Image("ic_heart")), size: .default) {}

// Text and raw icon (not tinted)
OUDSLink(text: "Brand", image: OUDSImage(asset: Image("ic_brand"), renderingMode: .original), size: .default) {}

// Navigate to previous page with link in a default size
OUDSLink(text: "Back", indicator: .previous, size: .default) { /* the action to process */ }

// Navigate to outside the app with link in a default size
OUDSLink(text: "Open outside", indicator: .external, size: .default) { /* the action to process */ }
```

### List items

The ``OUDSStaticListItem`` displays a non-interactive row of information, ``OUDSNavigationListItem`` adds tap interaction and a navigation affordance indicator (chevron or external link icon),
and ``OUDSActionListItem`` adds tap interaction to trigger an action without any indicator.

All these components use an ``OUDSListItemData`` model for their textual content, and accept optional leading and trailing elements.

#### Action list item

Use ``OUDSActionListItem`` when tapping the row should trigger an action which is not a navigation (e.g. make a call, send an email, share content).
It looks like an ``OUDSNavigationListItem`` but never displays any indicator.

```swift
// Simple action
OUDSActionListItem(
    data: OUDSListItemData(label: .textual("Call us"))
) {
    // Start the call
}

// With a leading avatar and a trailing text
let avatar = OUDSListItemAvatar(type: .icon, size: .medium)

OUDSActionListItem(
    data: OUDSListItemData(label: "Profile", description: "Share your profile"),
    leading: .avatar(avatar),
    trailing: .text(.labelMuted("Share"))
) {
    // Share the profile
}

// With a custom view as trailing
OUDSActionListItem(
    data: OUDSListItemData(label: .textual("SMS credit")),
    trailing: .slot {
        OUDSCircularProgressIndicator(progress: 0.75)
    }
) {
    // Refill the credit
}

// With slot and bottomSlot
OUDSActionListItem(
    data: OUDSListItemData(
        label: "Settings",
        textSlot: .init { Text("Slot content") },
        bottomSlot: .init { Text("Bottom content") },
        helperText: "Helper text"
    )
) {
    // Perform the action
}
```

#### Navigable list item

Use ``OUDSNavigationListItem`` when tapping the row should trigger an action. The ``OUDSNavigationListItemIndicatorType`` defines the visual indicator shown:

@TabNavigator {
    @Tab("Orange") {
        ![A list item component in light and dark modes with Orange theme](component_navigation_list_item_Orange)
    }
    @Tab("Orange Compact") {
        ![A list item component in light and dark modes with Orange compact theme](component_navigation_list_item_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A list item component in light and dark modes with Sosh theme](component_navigation_list_item_Sosh)
    }
    @Tab("Wireframe") {
        ![A list item component in light and dark modes with Wireframe theme](component_navigation_list_item_Wireframe)
    }
}

```swift
// Forward navigation (default)
OUDSNavigationListItem(
    data: OUDSListItemData(label: .textual("Next screen"))
) {
    // Navigate to next screen
}

// External navigation
OUDSNavigationListItem(
    data: OUDSListItemData(label: .textual("Open website")),
    indicatorType: .external
) {
    openURL(url)
}

// Backward navigation
OUDSNavigationListItem(
    data: OUDSListItemData(label: .textual("Go back")),
    indicatorType: .previous
) {
    // Navigate back
}

// With a leading avatar and a trailing text
let avatar = OUDSListItemAvatar(type: .icon, size: .medium)

OUDSNavigationListItem(
    data: OUDSListItemData(label: "Profile", description: "View your profile"),
    leading: .avatar(avatar),
    trailing: .text(.labelMuted("Details"))
) {
    // Navigate to profile
}

// With a leading async image loaded from URL
OUDSNavigationListItem(
    data: OUDSListItemData(label: "Product", description: "View product details"),
    leading: .image(OUDSListItemImage(asyncImage: AsyncImage(url: URL(string: "https://example.com/product.png")), description: "Product thumbnail", size: .medium))
) {
    // Navigate to product
}

// With async image and custom placeholder
let asyncImageWithPlaceholder = AsyncImage(url: URL(string: "https://example.com/product.png")) { image in
    image.resizable()
} placeholder: {
    ProgressView()
}

OUDSNavigationListItem(
    data: OUDSListItemData(label: "Loading Product", description: "View product details"),
    leading: .image(OUDSListItemImage(asyncImage: asyncImageWithPlaceholder, description: "Product thumbnail", size: .medium))
) {
    // Navigate to product
}

// List item with slot (displayed under texts, before helper text)
OUDSNavigationListItem(
    data: OUDSListItemData(
        label: "Settings",
        textSlot: .init { Text("Configure options") },
        helperText: "Helper text"
    )
) {
    // Navigate to settings
}

// List item with bottomSlot (displayed under main content, before helper text)
OUDSNavigationListItem(
    data: OUDSListItemData(
        label: "Profile",
        bottomSlot: .init { Text("Additional info") },
        helperText: "Helper text"
    )
) {
    // Navigate to profile
}

// List item with both slot and bottomSlot
OUDSNavigationListItem(
    data: OUDSListItemData(
        label: "Settings",
        textSlot: .init { Text("Slot content") },
        bottomSlot: .init { Text("Bottom content") },
        helperText: "Helper text"
    )
) {
    // Navigate to settings
}
```

#### Navigation link

Use ``OUDSNavigationLink`` to get a ``OUDSNavigationListItem`` backed by a `NavigationLink` which displays a destination view when tapped.
It accepts the same content as ``OUDSNavigationListItem``: an ``OUDSListItemData`` and optional leading and trailing elements.
The label of the data is also used as navigation title of the destination.

```swift
// Simple navigation link
OUDSNavigationLink(data: OUDSListItemData(label: .textual("Profile"))) {
    MyProfileView()
}

// With description, leading avatar and trailing text
OUDSNavigationLink(
    data: OUDSListItemData(label: "Profile", description: "View your profile"),
    leading: .avatar(OUDSListItemAvatar(type: .icon, size: .medium)),
    trailing: .text(.labelMuted("Details"))
) {
    MyProfileView()
}
```

> Note: The initializers of ``OUDSNavigationLink`` taking a `title` or a `LocalizedStringKey` are deprecated since 3.3.0, use the one taking an ``OUDSListItemData`` instead. See the migration guide.

#### Static list item

Use ``OUDSStaticListItem`` when the row is display-only and should not trigger any action or navigation.

@TabNavigator {
    @Tab("Orange") {
        ![A list item component in light and dark modes with Orange theme](component_static_list_item_Orange)
    }
    @Tab("Orange Compact") {
        ![A list item component in light and dark modes with Orange compact theme](component_static_list_item_OrangeCompact)
    }
    @Tab("Sosh") {
        ![A list item component in light and dark modes with Sosh theme](component_static_list_item_Sosh)
    }
    @Tab("Wireframe") {
        ![A list item component in light and dark modes with Wireframe theme](component_static_list_item_Wireframe)
    }
}


```swift
// Simple list item with a label only
OUDSStaticListItem(data: OUDSListItemData(label: .textual("Label")))

// List item with full textual content
OUDSStaticListItem(data: OUDSListItemData(
    label: .textual("Label", isBold: true),
    description: "Description",
    overline: "Overline",
    extraLabel: "Extra label",
    helperText: "Helper text providing guidance"
))

// List item with a leading icon and a trailing badge
let icon = OUDSListItemIcon(status: .info, description: "", size: .medium)

OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("Notifications")),
    leading: .icon(icon),
    trailing: .badge(.count(.init(3, accessibilityLabel: "3 notifications", status: .negative, size: .medium)))
)

// List item with a leading image (static asset)
OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("Product")),
    leading: .image(OUDSListItemImage(asset: Image("product_thumb"), size: .medium))
)

// List item with a leading async image (from URL)
OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("Remote Product")),
    leading: .image(OUDSListItemImage(asyncImage: AsyncImage(url: URL(string: "https://example.com/image.png")), description: "Product image", size: .medium))
)

// List item with async image and custom placeholder
let asyncImageWithPlaceholder = AsyncImage(url: URL(string: "https://example.com/image.png")) { image in
    image.resizable()
} placeholder: {
    ProgressView()
}

OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("Loading Product")),
    leading: .image(OUDSListItemImage(asyncImage: asyncImageWithPlaceholder, description: "Product image", size: .medium))
)

// List item with a trailing image
OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("Status")),
    trailing: .image(OUDSListItemImage(asset: Image("status_icon"), size: .small))
)

// List item with slot (displayed under texts, before helper text)
OUDSStaticListItem(
    data: OUDSListItemData(
        label: "With slot",
        textSlot: .init { Text("Additional content") },
        helperText: "Helper text"
    )
)

// List item with bottom slot (displayed under main content, before helper text)
OUDSStaticListItem(
    data: OUDSListItemData(
        label: "With bottom slot",
        bottomSlot: .init { Text("Bottom content") },
        helperText: "Helper text"
    )
)

// List item with both slot and bottomSlot
OUDSStaticListItem(
    data: OUDSListItemData(
        label: "Label",
        textSlot: .init { Text("Slot content") },
        bottomSlot: .init { Text("Bottom content") },
        helperText: "Helper text"
    )
)
```

#### Rich text content

Every textual field (`label`, `description`, `overline`, `extraLabel`, `helperText`) accepts
a raw `String`, a localized string or an `AttributedString`. The optional fields use ``OUDSTextualContent``
(`.raw` / `.localized` / `.rich`) while the label uses ``OUDSListItemData/Label``
(`.textual` / `.custom`). The former `.text` case was removed in 4.0.0; use `.textual(.raw(title), isBold: bold)` for a `String` variable.

String literals are accepted thanks to `ExpressibleByStringLiteral` on both types, so plain
text call sites remain concise: `label: "Label", description: "Description"`.

```swift
// Fully styled label and overline (user controls fonts, colors, markdown…)
let styledLabel = AttributedString.from(text: "Premium",
                                        foregroundColor: .orange,
                                        font: .headline)
let styledOverline = AttributedString.from(text: "FEATURED",
                                           foregroundColor: .purple,
                                           font: .caption)

OUDSStaticListItem(data: OUDSListItemData(
    label: .textual(.rich(styledLabel)),
    description: "Plain description via string literal",
    overline: .rich(styledOverline),
    extraLabel: .localized("extra.label.key"),
    helperText: .rich(AttributedString("A rich helper"))
))
```

### Tab bars

@TabNavigator {
    @Tab("Orange (Liquid Glass)") {
        ![A tab bar component with Liquid Glass in light mode with Orange theme](component_tabBar_LiquidGlass_Orange_light)
        ![A tab bar component with Liquid Glass in dark mode with Orange theme](component_tabBar_LiquidGlass_Orange_dark)
    }
    @Tab("Orange Compact (Liquid Glass)") {
        ![A tab bar component with Liquid Glass in light mode with Orange Compact theme](component_tabBar_LiquidGlass_OrangeCompact_light)
        ![A tab bar component with Liquid Glass in dark mode with Orange Compact theme](component_tabBar_LiquidGlass_OrangeCompact_dark)
    }
    @Tab("Sosh (Liquid Glass)") {
        ![A tab bar component with Liquid Glass in light mode with Sosh theme](component_tabBar_LiquidGlass_Sosh_light)
        ![A tab bar component with Liquid Glass in dark mode with Sosh theme](component_tabBar_LiquidGlass_Sosh_dark)
    }
    @Tab("Wireframe (Liquid Glass)") {
        ![A tab bar component with Liquid Glass in light mode with Wireframe theme](component_tabBar_LiquidGlass_Wireframe_light)
        ![A tab bar component with Liquid Glass in dark mode with Wireframe theme](component_tabBar_LiquidGlass_Wireframe_dark)
    }
}

@TabNavigator {
    @Tab("Orange") {
        ![A tab bar component without Liquid Glass in light mode with Orange theme](component_tabBar_Orange_light)
        ![A tab bar component without Liquid Glass in dark mode with Orange theme](component_tabBar_Orange_dark)
    }
    @Tab("Orange Compact") {
        ![A tab bar component without Liquid Glass in light mode with Orange Compact theme](component_tabBar_OrangeCompact_light)
        ![A tab bar component without Liquid Glass in dark mode with Orange Compact theme](component_tabBar_OrangeCompact_dark)
    }
    @Tab("Sosh") {
        ![A tab bar component without Liquid Glass in light mode with Sosh theme](component_tabBar_Sosh_light)
        ![A tab bar component without Liquid Glass in dark mode with Sosh theme](component_tabBar_Sosh_dark)
    }
    @Tab("Wireframe") {
        ![A tab bar component without Liquid Glass in light mode with Wireframe theme](component_tabBar_Wireframe_light)
        ![A tab bar component without Liquid Glass in dark mode with Wireframe theme](component_tabBar_Wireframe_dark)
    }
}

The ``OUDSTabBar`` provides a native SwiftUI `TabView` with use of OUDS effects and styles.
The ``OUDSTabBar`` lets users define their own hierarchy of views associated to tab items.

```swift        
// Use the OUDS tab bar to wrap tab bar items and associated views.
// Declare a @State to hold the selected tab index, then pass it as a binding.
@State private var selectedTab = 0

OUDSTabBar(selectedTab: $selectedTab, count: 3) {
        
    // Add the views with the SwiftUI tab item and labels
    // No need to define colors, everything is done inside OUDSTabBar
    SomeView()
        .tabItem {
            Label("Label 1", image: "image_1")
        }
        .tag(0)
    OtherView()
        .tabItem {
            Label("Label 2", image: "image_2")
        }
        .tag(1)
    LastView()
        .tabItem {
            Label("Label 3", image: "image_3")
        }
        .tag(2)
}
```

### Tab views

The `OUDSTabView` and `OUDSLiquidGlassTabView` use the native SwiftUI `Tab` API with OUDS styles.
They are complementary to ``OUDSTabBar``:

- `OUDSTabView` — iOS 18+ / macOS 15+ / visionOS 2+, exposes a `Binding<Int>` for programmatic selection, requires an explicit `value: Int` on every `Tab`.
- `OUDSLiquidGlassTabView` — iOS 26+ / macOS 26+ / visionOS 26+ only, accepts `Tab` without `value:` and `Tab(role: .search)`, selection is managed natively.

```swift
// OUDSTabView — iOS 18+
// Every Tab must carry an explicit value: Int matching the selectedTab binding
@State private var selectedTab = 0

OUDSTabView(selectedTab: $selectedTab, count: 4) {
    Tab("Label 1", image: "image_1", value: 0) { FirstView() }
    Tab("Label 2", image: "image_2", value: 1) { SecondView() }
    Tab("Label 3", image: "image_3", value: 2) { ThirdView() }
    Tab(value: 3, role: .search) { SearchView() }
}
```

```swift
// OUDSLiquidGlassTabView — iOS 26+ only
// Supports Tab without value: and Tab(role: .search), no selection binding
OUDSLiquidGlassTabView {
    Tab("Label 1", image: "image_1") { FirstView() }
    Tab("Label 2", image: "image_2") { SecondView() }
    Tab("Label 3", image: "image_3") { ThirdView() }
    Tab(role: .search) { SearchView() }
}
```

### Toolbars

The toolbars components provide top and bottom navigation bars. They rely on SwiftUI toolbars and expose OUDS styles.
Top toolbars provide a title and optional subtitle, while bottom toolbars focus on actions.

There are different style depending to Liquid Glass (iOS 26+) or not (iOS 18 and older).

#### Top toolbar

@TabNavigator {
    @Tab("Orange (Liquid Glass)") {
        ![A toolbar top component with Liquid Glass in light mode with Orange theme](component_toolBarTop_LiquidGlass_Orange_light)
        ![A toolbar top component with Liquid Glass in dark mode with Orange theme](component_toolBarTop_LiquidGlass_Orange_dark)
    }
    @Tab("Orange Compact (Liquid Glass)") {
        ![A toolbar top component with Liquid Glass in light mode with Orange Compact theme](component_toolBarTop_LiquidGlass_OrangeCompact_light)
        ![A toolbar top component with Liquid Glass in dark mode with Orange Compact theme](component_toolBarTop_LiquidGlass_OrangeCompact_dark)
    }
    @Tab("Sosh (Liquid Glass)") {
        ![A toolbar top component with Liquid Glass in light mode with Sosh theme](component_toolBarTop_LiquidGlass_Sosh_light)
        ![A toolbar top component with Liquid Glass in dark mode with Sosh theme](component_toolBarTop_LiquidGlass_Sosh_dark)
    }
    @Tab("Wireframe (Liquid Glass)") {
        ![A toolbar top component with Liquid Glass in light mode with Wireframe theme](component_toolBarTop_LiquidGlass_Wireframe_light)
        ![A toolbar top component with Liquid Glass in dark mode with Wireframe theme](component_toolBarTop_LiquidGlass_Wireframe_dark)
    }
}

@TabNavigator {
    @Tab("Orange") {
        ![A toolbar top component with Liquid Glass in light mode with Orange theme](component_toolBarTop_Orange_light)
        ![A toolbar top component with Liquid Glass in dark mode with Orange theme](component_toolBarTop_Orange_dark)
    }
    @Tab("Orange Compact") {
        ![A toolbar top component with Liquid Glass in light mode with Orange Compact theme](component_toolBarTop_OrangeCompact_light)
        ![A toolbar top component with Liquid Glass in dark mode with Orange Compact theme](component_toolBarTop_OrangeCompact_dark)
    }
    @Tab("Sosh") {
        ![A toolbar top component with Liquid Glass in light mode with Sosh theme](component_toolBarTop_Sosh_light)
        ![A toolbar top component with Liquid Glass in dark mode with Sosh theme](component_toolBarTop_Sosh_dark)
    }
    @Tab("Wireframe") {
        ![A toolbar top component with Liquid Glass in light mode with Wireframe theme](component_toolBarTop_Wireframe_light)
        ![A toolbar top component with Liquid Glass in dark mode with Wireframe theme](component_toolBarTop_Wireframe_dark)
    }
}

> **Principal item**: at most one item can be placed in the principal (center) position with `principalItem:`. When a `principalItem`
> is set, the subtitle is **never** displayed (whatever `hasLargeTitle` is), because SwiftUI's `.principal` placement only replaces
> the inline compact bar title, not `.navigationSubtitle()` (iOS 26+), which would otherwise keep floating with no visible title next
> to it. The title itself is displayed only if `hasLargeTitle` is `true`, in which case it appears below the bar (large title mode).

> **VoiceOver label**: if the visual title and subtitle are not satisfying for visually impaired people, a dedicated label can be
> provided with the `accessibilityLabel` parameter. VoiceOver will then vocalize this label **instead of** the title **and** the
> subtitle. It is only relevant when there is no large title (`hasLargeTitle` is `false`) and no `principalItem`, otherwise it is not
> applied. Prefer `nil` to an empty string.

```swift
// Apply once on the root NavigationStack to style the system navigation bar
NavigationStack {
    SomeView()
        .toolBarTop("Title",
                    leadingItems: {
                        // Back button — system dismiss is automatic, no closure needed
                        OUDSToolBarItem(navigation: .back())
                    },
                    principalItem: OUDSToolBarItem(icon: Image(decorative: "search"), accessibilityLabel: "Search") { /* Action to process */ },
                    trailingItems: {
                        OUDSToolBarItem(label: "Label") { /* Action to process */ }
                        OUDSToolBarItem(icon: Image(decorative: "some_image"), accessibilityLabel: "Label") { /* Action to process */ }
                    })
}
.oudsNavigationBarAppearance() // required — apply on the NavigationStack, not on the child view

// Principal item + hasLargeTitle: title is displayed below the bar (large mode), subtitle is never displayed
SomeView()
    .toolBarTop("Title",
                hasLargeTitle: true,
                subtitle: "This subtitle will never be shown because a principalItem is set",
                principalItem: OUDSToolBarItem(icon: Image(decorative: "search"), accessibilityLabel: "Search") { })

// Principal item without hasLargeTitle: neither title nor subtitle are displayed
SomeView()
    .toolBarTop("Title", principalItem: OUDSToolBarItem(icon: Image(decorative: "search"), accessibilityLabel: "Search") { })

// Dedicated VoiceOver label, vocalized instead of title and subtitle (no large title, no principal item)
SomeView()
    .toolBarTop("Title", subtitle: "Subtitle", accessibilityLabel: "Label read by VoiceOver")

// Close button — .close takes NO closure, dismiss is handled automatically
SomeView()
    .toolBarTop("Title",
                leadingItems: {
                    OUDSToolBarItem(navigation: .close)
                })

// Back button with a visible label (label text is ignored on iOS 26+ / Liquid Glass)
SomeView()
    .toolBarTop("Title",
                leadingItems: {
                    OUDSToolBarItem(navigation: .back(label: "Cancel"))
                })

// Back button with custom action executed before automatic dismiss
SomeView()
    .toolBarTop("Title",
                leadingItems: {
                    OUDSToolBarItem(navigation: .back(label: "Back") { saveDraft() })
                })

// On iOS ≤ 18, add on the root view to color the system back-button chevron correctly
.accentColor(theme.colors.contentDefault)
```

#### Bottom toolbar

@TabNavigator {
    @Tab("Orange (Liquid Glass)") {
        ![A toolbar bottom component with Liquid Glass in light mode with Orange theme](component_toolBarBottom_LiquidGlass_Orange_light)
        ![A toolbar bottom component with Liquid Glass in dark mode with Orange theme](component_toolBarBottom_LiquidGlass_Orange_dark)
    }
    @Tab("Orange Compact (Liquid Glass)") {
        ![A toolbar bottom component with Liquid Glass in light mode with Orange Compact theme](component_toolBarBottom_LiquidGlass_OrangeCompact_light)
        ![A toolbar bottom component with Liquid Glass in dark mode with Orange Compact theme](component_toolBarBottom_LiquidGlass_OrangeCompact_dark)
    }
    @Tab("Sosh (Liquid Glass)") {
        ![A toolbar bottom component with Liquid Glass in light mode with Sosh theme](component_toolBarBottom_LiquidGlass_Sosh_light)
        ![A toolbar bottom component with Liquid Glass in dark mode with Sosh theme](component_toolBarBottom_LiquidGlass_Sosh_dark)
    }
    @Tab("Wireframe (Liquid Glass)") {
        ![A toolbar bottom component with Liquid Glass in light mode with Wireframe theme](component_toolBarBottom_LiquidGlass_Wireframe_light)
        ![A toolbar bottom component with Liquid Glass in dark mode with Wireframe theme](component_toolBarBottom_LiquidGlass_Wireframe_dark)
    }
}

@TabNavigator {
    @Tab("Orange") {
        ![A toolbar bottom component with Liquid Glass in light mode with Orange theme](component_toolBarBottom_Orange_light)
        ![A toolbar bottom component with Liquid Glass in dark mode with Orange theme](component_toolBarBottom_Orange_dark)
    }
    @Tab("Orange Compact") {
        ![A toolbar bottom component with Liquid Glass in light mode with Orange Compact theme](component_toolBarBottom_OrangeCompact_light)
        ![A toolbar bottom component with Liquid Glass in dark mode with Orange Compact theme](component_toolBarBottom_OrangeCompact_dark)
    }
    @Tab("Sosh") {
        ![A toolbar bottom component with Liquid Glass in light mode with Sosh theme](component_toolBarBottom_Sosh_light)
        ![A toolbar bottom component with Liquid Glass in dark mode with Sosh theme](component_toolBarBottom_Sosh_dark)
    }
    @Tab("Wireframe") {
        ![A toolbar bottom component with Liquid Glass in light mode with Wireframe theme](component_toolBarBottom_Wireframe_light)
        ![A toolbar bottom component with Liquid Glass in dark mode with Wireframe theme](component_toolBarBottom_Wireframe_dark)
    }
}

```swift
// Leading + trailing split — works on all supported OS versions
SomeView()
    .toolBarBottom(leadingItems: {
        OUDSToolBarItem(label: "Some label") { /* Action to process */ }
    }, trailingItems: {
        OUDSToolBarItem(icon: Image(decorative: "some_image"), accessibilityLabel: "Label") { /* Action to process */ }
    })

// Grouped / centered — meaningful on iOS 26+ (Liquid Glass) only
// On earlier OS versions the system splits the items into leading/trailing positions.
SomeView()
    .toolBarBottom(groupedItems: {
        OUDSToolBarItem(label: "Save") { /* Action to process */ }
        OUDSToolBarItem(icon: Image(decorative: "ic_delete"), accessibilityLabel: "Delete") { /* Action to process */ }
    })
```
