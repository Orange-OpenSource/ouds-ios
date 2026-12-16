---
name: ouds-ios-components-navigations
description: Usage and code examples for OUDS iOS Navigations components — OUDSLink, list items, OUDSLineTabs, OUDSContainedTabs, OUDSTabBar and Toolbars (toolBarTop / toolBarBottom + OUDSToolBarItem). Load the ouds-ios-framework-usage skill first for imports, themes and image rules.
license: MIT
---

# OUDS Navigations components

> Prerequisite: load `ouds-ios-framework-usage` first for imports, themes and image rules
> (`OUDSImage`, `// swiftlint:disable:next accessibility_label_for_image`).

## Link

```swift
OUDSLink(text: "Text", size: .default) {}
OUDSLink(text: "Text", indicator: .previous, size: .default) {}
OUDSLink(text: "Text", image: OUDSImage(asset: Image("ic")), size: .default) {}
OUDSLink(text: "Text", image: OUDSImage(asset: Image("ic"), renderingMode: .original), size: .default) {} // raw image (not tinted)
```

---

## Line and Contained Tabs

Use `OUDSLineTabs` or `OUDSContainedTabs` to switch between related sections of a screen.
Available on iOS/iPadOS 15+, macOS 13+, tvOS 16+ and visionOS 1+.

```swift
@State private var section = 0

OUDSLineTabs(selection: $section, distribution: .startAligned(showsPreviousButton: false)) {
    OUDSTabItem(tag: 0, label: "Overview")
    OUDSTabItem(tag: 1, label: .rich(AttributedString("Details")), description: "Recent activity",
                trailing: .badge(.count(3, accessibilityLabel: "3 new items")))
}
```

The array initializer works with the same selection binding:

```swift
OUDSContainedTabs(selection: $section, tabs: [
    OUDSTabItem(tag: 0, label: "Overview"),
    OUDSTabItem(tag: 1, label: "Details", trailing: .tag(OUDSTag(label: "New", size: .small))),
], hasDivider: false)
```

- Activating an enabled tab updates the selection binding. The app renders the selected section.
- The builder accepts arrays, conditions and Swift `for` loops. The `tabs:` array initializer uses the same item model.
- Both variants default to justified distribution, strong labels and grid margins.
- Layouts: `.textOnly` (default), `.textLeadingAsset` (asset before the label), `.textTopAsset` (asset above the label) and `.assetOnly` (asset without visible text). Supply an `OUDSImage` on every tab in an asset layout and keep the label for accessibility in `.assetOnly`.
- Line tabs show the bottom divider by default. Contained tabs follow the theme when `hasDivider` is `true` (the default). Set `hasDivider: false` to hide the divider in either variant.
- `trailing` accepts a standard badge (`.extraSmall`), a count badge (`.medium`) or an `OUDSTag`. Badge sizes are enforced by the tabs component.
- Badges follow the label on tabs without an image and overlay the image's top trailing corner on tabs that display one. Tags follow the visible label or the image in asset-only layout.
- `.justified` shares the available width and reduces padding if needed. If the headers still do not fit, the row scrolls at the tabs' preferred widths without scroll buttons.
- `.startAligned()` scrolls when the items overflow. Previous and next buttons are optional and only scroll the row.
- `hasStickyBackground` applies a background with grid margins; arrange pinning in the app. Use `.showSkeleton(isVisible:)` to replace the row while loading.

---

## Tab Bar

> Never combine with `OUDSToolBarBottom` on the same screen.

```swift
// iOS 15–25
@State private var selectedTab = 0
OUDSTabBar(selectedTab: $selectedTab, count: 3) {
    SomeView().tabItem { Label("Tab 1", image: "ic_1") }.tag(0)
    OtherView().tabItem { Label("Tab 2", image: "ic_2") }.tag(1)
}

// iOS 26+
OUDSTabBar {
    SomeView().tabItem { Label("Tab 1", image: "ic_1") }
    OtherView().tabItem { Label("Tab 2", image: "ic_2") }
}
```

> Tab bar images: 26×26 pt. `OUDSTabBar(selected:count:content:)` (plain `Int`) is deprecated — use `selectedTab: Binding<Int>`.

---

## Toolbars

> Availability: iOS 15+, visionOS 1+. Not available on watchOS, tvOS, macOS.

**Setup (top toolbar):**
- Must be inside `NavigationStack`.
- Call `.oudsNavigationBarAppearance()` once on the root `NavigationStack`.
- On iOS ≤ 18: add `.accentColor(theme.colors.contentDefault)` on root view for the back chevron.
- `subtitle` rendered on iOS 26+ only; ignored when `hasLargeTitle: true`.
- `principalItem` (at most one item, center position): when set, `subtitle` is **never** displayed (whatever `hasLargeTitle` is —
  `.principal` only replaces the inline bar title, not `.navigationSubtitle()` on iOS 26+); `title` is displayed only if
  `hasLargeTitle: true` (shown below the bar, large mode — never inside the bar next to `principalItem`).
- `accessibilityLabel` (optional, `nil` by default): use it when the visual title/subtitle is not satisfying for visually impaired
  people and a dedicated VoiceOver label is needed. VoiceOver then vocalizes this label **instead of** the title **and** the subtitle.
  Only relevant without large title (`hasLargeTitle: false`) and without `principalItem`; otherwise it is not applied
  (a warning is logged). Never pass an empty string, use `nil` instead.

**Setup (bottom toolbar):**
- Never combine with `OUDSTabBar` on the same screen.
- `groupedItems` layout meaningful on iOS 26+ only.

```swift
// Top — minimal
NavigationStack {
    ContentView().toolBarTop("Title")
}

// Top — with items
NavigationStack {
    ContentView()
        .toolBarTop("Title",
            leadingItems: { OUDSToolBarItem(navigation: .back()) },
            principalItem: OUDSToolBarItem(icon: Image("ic_search"), accessibilityLabel: "Search") {},
            trailingItems: {
                OUDSToolBarItem(icon: Image("ic_settings"), accessibilityLabel: "Settings") {}
            })
}

// Top — principalItem + hasLargeTitle: title shown below the bar (large mode), subtitle never shown
ContentView()
    .toolBarTop("Title", hasLargeTitle: true, subtitle: "Never shown",
        principalItem: OUDSToolBarItem(icon: Image("ic_search"), accessibilityLabel: "Search") {})

// Top — principalItem without hasLargeTitle: neither title nor subtitle shown
ContentView()
    .toolBarTop("Title", principalItem: OUDSToolBarItem(icon: Image("ic_search"), accessibilityLabel: "Search") {})

// Top — large title + subtitle (subtitle iOS 26+ only)
ContentView().toolBarTop("Title", hasLargeTitle: true, subtitle: "Sub")

// Top — dedicated VoiceOver label replacing title + subtitle (no large title, no principalItem)
ContentView().toolBarTop("Title", subtitle: "Sub", accessibilityLabel: "Label read by VoiceOver")

// Bottom — leading/trailing split
ContentView()
    .toolBarBottom(
        leadingItems: { OUDSToolBarItem(label: "Edit") {} },
        trailingItems: { OUDSToolBarItem(icon: Image("ic_share"), accessibilityLabel: "Share") {} })

// Bottom — grouped (iOS 26+ only)
ContentView()
    .toolBarBottom(groupedItems: {
        OUDSToolBarItem(label: "Save") {}
        OUDSToolBarItem(icon: Image("ic_delete"), accessibilityLabel: "Delete") {}
    })
```

**`OUDSToolBarItem` reference:**

```swift
OUDSToolBarItem(label: "Edit") {}                              // text action
OUDSToolBarItem(icon: Image("ic"), accessibilityLabel: "X") {} // icon action
OUDSToolBarItem(navigation: .back())                           // back — auto dismiss
OUDSToolBarItem(navigation: .back(label: "Cancel"))            // back with label (ignored iOS 26+)
OUDSToolBarItem(navigation: .back(label: "Back") { saveDraft() }) // back + custom action
OUDSToolBarItem(navigation: .close)                            // close — NO closure, auto dismiss

// Badge on icon (v2.0.0+) — icon actions only
OUDSToolBarItem(action: .icon(asset: Image("ic_bell"), accessibilityLabel: "Notif",
                              badgeType: .standard))
OUDSToolBarItem(action: .icon(asset: Image("ic_mail"), accessibilityLabel: "Mail",
                              badgeType: .number(count: 9)))

// Action style — iOS 26+ only
if #available(iOS 26, *) {
    OUDSToolBarItem(action: .label("Save", emphasized: false, accessibilityHint: nil) {},
                    style: .prominent)  // .default | .prominent | .tinted
}

// Custom view
OUDSToolBarItem { Menu("More") { Button("Option 1") {} } }

// Conditional (result-builder syntax)
.toolBarTop("Title", principalItem: showSearch ? OUDSToolBarItem(icon: Image("ic_search"), accessibilityLabel: "Search") { showSearch = false } : nil, trailingItems: {
    if isEditing {
        OUDSToolBarItem(label: "Done") { isEditing = false }
    } else {
        OUDSToolBarItem(label: "Edit") { isEditing = true }
    }
})
```

> Badge rendering: iOS ≤ 25 → `OUDSBadgeStandard` / `OUDSBadgeCount`; iOS 26+ top → native system badge; iOS 26+ bottom → `OUDSBadgeStandard` / `OUDSBadgeCount` forced.

---

## List Items

### Common Patterns

**Shared types:**

| Type | Purpose |
|------|---------|
| `OUDSListItemData` | Textual data: label, description, overline, extraLabel, helperText, textSlot, bottomSlot |
| `OUDSListItemData.Label` | Label content: `.textual(OUDSTextualContent, isBold:)` or `.custom(AnyView, accessibilityLabel:)`; string-literal convertible |
| `OUDSTextualContent` | Shared text payload for `description` / `overline` / `extraLabel` / `helperText`: `.raw(String)`, `.localized(LocalizedStringKey, tableName:, bundle:)` or `.rich(AttributedString)`; string-literal convertible |
| `OUDSListItemLeading` | Leading element: icon, image, flag, avatar, custom view |
| `OUDSListItemTrailing` | Trailing element: text, badge, tag, icon, image, flag, avatar, custom view |

> `.slot { ... }` accepts any `@ViewBuilder` content (e.g. `OUDSCircularProgressIndicator`, custom control). Unlike `.flag`/`.avatar`,
> it is **not** auto-hidden from accessibility — the custom view must carry its own accessibility label/value.

> **Rich text**: every textual field (label, description, overline, extraLabel, helperText) accepts
> a raw `String`, a localized string or a styled `AttributedString`. Pass string literals directly
> (`label: "Label", description: "Desc"`), or use `.textual(.rich(...))` for the label and
> `.rich(...)` / `.localized(...)` for the other fields. `Label.text` was removed in v4.0.0;
> use `.textual(.raw(title), isBold: bold)` for a `String` variable.

**Shared view modifiers:**

```swift
.oudsListItemSize(.standard)   // or .small
.oudsListItemContainerAlignment(.center)  // or .top
.oudsListItemStyle(divider: true, background: false)
.oudsListCardStyle(.outlined())
.oudsListItemRoundedMedia(true)
```

---

### Static List Item

```swift
// Minimal
OUDSStaticListItem(data: OUDSListItemData(label: .textual("Label")))

// Full textual content (string literals auto-convert to .raw OUDSTextualContent)
OUDSStaticListItem(data: OUDSListItemData(
    label: "Label",
    description: "Description",
    overline: "Overline",
    extraLabel: "Extra"
))

// Rich text content for any textual field
OUDSStaticListItem(data: OUDSListItemData(
    label: .textual(.rich(AttributedString.from(text: "Premium", foregroundColor: .orange, font: .headline))),
    description: .rich(myStyledDescription),
    overline: "Plain overline",
    helperText: .rich(AttributedString.from(text: "A rich helper", foregroundColor: .gray, font: .caption))
))

// Alternative: using theme colors
OUDSStaticListItem(data: OUDSListItemData(
    label: .textual(.rich(AttributedString.from(
        text: "Important",
        foregroundColor: Color(hexadecimalCode: theme.colors.repositoryNegativeHigh),
        font: .body
    ))),
    description: .rich(AttributedString.from(
        text: "Warning",
        foregroundColor: Color(hexadecimalCode: theme.colors.repositoryOpacityWarningMedium),
        font: .body
    ))
))

// With leading icon
OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("Info")),
    leading: .icon(OUDSListItemIcon(status: .info, description: "", size: .medium))
)

// With trailing badge
OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("Notifications")),
    trailing: .badge(.count(.init(3, accessibilityLabel: "3", status: .negative, size: .medium)))
)

// With avatar + tag
OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("Profile")),
    leading: .avatar(OUDSListItemAvatar(type: .icon, size: .medium, accessibilityLabel: "")),
    trailing: .tag(OUDSTag(label: "New", size: .small))
)

// With trailing text
OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("Status")),
    trailing: .text(.labelMuted("Active"))
)

// With flag
OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("Country")),
    leading: .flag(OUDSListItemFlag(asset: Image("flag_fr"), description: "France"))
)

// With slot (view under texts, before helper text)
OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("With slot"), textSlot: .init { Text("Additional content") })
)

// With bottomSlot (view under main content, before helper text)
OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("With bottom slot"), bottomSlot: .init { Text("Bottom content") })
)

// With both slot and bottomSlot
OUDSStaticListItem(
    data: OUDSListItemData(
        label: "Label",
        textSlot: .init { Text("Slot content") },
        bottomSlot: .init { Text("Bottom content") },
        helperText: "Helper text"
    )
)

// With a custom view in leading/trailing (e.g. a gauge for a remaining SMS credit)
OUDSStaticListItem(
    data: OUDSListItemData(label: .textual("SMS credit")),
    trailing: .slot {
        OUDSCircularProgressIndicator(progress: 0.75)
    }
)
```

---

### Navigation List Item

```swift
// Forward navigation (default)
OUDSNavigationListItem(data: OUDSListItemData(label: .textual("Next"))) {
    // action
}

// Backward navigation
OUDSNavigationListItem(data: OUDSListItemData(label: .textual("Back")), indicatorType: .previous) {
    // action
}

// External navigation
OUDSNavigationListItem(data: OUDSListItemData(label: .textual("Website")), indicatorType: .external) {
    openURL(url)
}

// With leading/trailing
OUDSNavigationListItem(
    data: OUDSListItemData(label: "Profile", description: "View details"),
    leading: .avatar(OUDSListItemAvatar(type: .initials("JD"), size: .medium)),
    trailing: .text(.labelMuted("Details"))
) {
    // navigate
}

// With slot (view under texts, before helper text)
OUDSNavigationListItem(
    data: OUDSListItemData(label: .textual("Settings"), textSlot: .init { Text("Configure options") })
) {
    // navigate
}

// With bottomSlot (view under main content, before helper text)
OUDSNavigationListItem(
    data: OUDSListItemData(label: .textual("Profile"), bottomSlot: .init { Text("Additional info") })
) {
    // navigate
}

// With both slot and bottomSlot
OUDSNavigationListItem(
    data: OUDSListItemData(
        label: "Settings",
        textSlot: .init { Text("Slot content") },
        bottomSlot: .init { Text("Bottom content") },
        helperText: "Helper text"
    )
) {
    // navigate
}

// With a custom view in leading/trailing (e.g. a gauge for a remaining SMS credit)
OUDSNavigationListItem(
    data: OUDSListItemData(label: .textual("SMS credit")),
    trailing: .slot {
        OUDSCircularProgressIndicator(progress: 0.75)
    }
) {
    // navigate to SMS credit details
}

// With external link + badge
OUDSNavigationListItem(
    data: OUDSListItemData(label: .textual("Documentation")),
    indicatorType: .external,
    trailing: .badge(.standard(.init(accessibilityLabel: "New", status: .accent, size: .small)))
) {
    openURL(url)
}
```

---

### Action List Item

> Like `OUDSNavigationListItem` without any indicator: use it when tapping the row triggers an action (call, share, …) and not a navigation.
> Same `data`, `leading`, `trailing` and view modifiers; the `action` closure is required and there is no `indicatorType`.

```swift
// Simple action
OUDSActionListItem(data: OUDSListItemData(label: .textual("Call us"))) {
    // start the call
}

// With leading/trailing
OUDSActionListItem(
    data: OUDSListItemData(label: "Profile", description: "Share your profile"),
    leading: .avatar(OUDSListItemAvatar(type: .icon, size: .medium)),
    trailing: .text(.labelMuted("Share"))
) {
    // share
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
    // perform the action
}

// With a custom view in trailing
OUDSActionListItem(
    data: OUDSListItemData(label: .textual("SMS credit")),
    trailing: .slot { OUDSCircularProgressIndicator(progress: 0.75) }
) {
    // refill
}
```

---

### Navigation Link

`OUDSNavigationLink` is an `OUDSNavigationListItem` backed by a `NavigationLink`: it displays a destination view when tapped.
It accepts the same `data`, `indicatorType`, `leading` and `trailing` as `OUDSNavigationListItem`, plus `style` and `destination`.
The label of `data` is used as navigation title of the destination. With `.previous`, `leading` is ignored.

```swift
// Simple navigation link
OUDSNavigationLink(data: OUDSListItemData(label: .textual("Profile"))) {
    MyProfileView()
}

// Bold label
OUDSNavigationLink(data: OUDSListItemData(label: .textual("Profile", isBold: true))) {
    MyProfileView()
}

// Localized label
OUDSNavigationLink(data: OUDSListItemData(label: .textual(.localized("profile.title")))) {
    MyProfileView()
}

// With description, leading and trailing
OUDSNavigationLink(
    data: OUDSListItemData(label: "Profile", description: "View your profile"),
    leading: .avatar(OUDSListItemAvatar(type: .icon, size: .medium)),
    trailing: .text(.labelMuted("Details"))
) {
    MyProfileView()
}
```

> **Deprecated since v3.3.0:** `OUDSNavigationLink(title:hasBoldLabel:…)` and `OUDSNavigationLink(_ key: LocalizedStringKey, …)`.
> Use `init(data:…)` instead. See `MIGRATION.md` v3.3.0.

---

### Associated Types — Icon

```swift
// Status icons
OUDSListItemIcon(status: .info, description: "", size: .medium)
OUDSListItemIcon(status: .warning, description: "", size: .large)
OUDSListItemIcon(status: .negative, description: "", size: .medium)
OUDSListItemIcon(status: .positive, description: "", size: .medium)

// Custom neutral icon
OUDSListItemIcon(status: .neutral(asset: Image("ic"), description: "Label"), size: .medium)

// Custom neutral icon with notification badge
OUDSListItemIcon(status: .neutral(asset: Image("ic"), description: "Label", badge: true), size: .medium)
```

---

### Associated Types — Avatar

```swift
// Avatar types
OUDSListItemAvatar(type: .icon, size: .medium)
OUDSListItemAvatar(type: .image(Image("photo")), size: .large)
OUDSListItemAvatar(type: .initials("AB"), size: .extraLarge)

// Avatar with badge
OUDSListItemAvatar(
    type: .icon,
    size: .medium,
    badgeType: .standard(.init(accessibilityLabel: "Online", status: .positive, size: .small))
)

OUDSListItemAvatar(
    type: .initials("JD"),
    size: .large,
    badgeType: .icon(.init(status: .negative, accessibilityLabel: "Offline", size: .small))
)
```

---

### Associated Types — Image & Flag

```swift
// Image (static)
OUDSListItemImage(asset: Image("photo"), size: .medium)
OUDSListItemImage(asset: Image("photo"), size: .large)

// Image (async from URL)
OUDSListItemImage(asyncImage: AsyncImage(url: URL(string: "https://example.com/photo.png")), description: "Photo", size: .medium)

// Image (async from URL with OUDSAsyncImage — cached)
OUDSListItemImage(
    asyncImage: OUDSAsyncImage(url: URL(string: "https://example.com/photo.png")),
    description: "Photo",
    size: .medium
)

// Image (async with custom content/placeholder)
OUDSListItemImage(
    asyncImage: AsyncImage(url: URL(string: "https://example.com/photo.png")) { image in
        image.resizable()
    } placeholder: {
        ProgressView()
    },
    description: "Photo",
    size: .medium
)

// Flag
OUDSListItemFlag(asset: Image("flag_fr"), description: "France")
OUDSListItemFlag(asset: Image("flag_us"), description: "USA")
```
