//
// Software Name: OUDS iOS
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.
//
// Authors: See CONTRIBUTORS.txt
// Software description: A SwiftUI components library with code examples for Orange Unified Design System
//

#if !os(watchOS)
import SwiftUI

/// A group of tabs with a line indicating the selected item.
/// It allows users to navigate between related views or sections within a page, a product or application context
/// (it can also be used within a page or within a defined content area).
/// Its underline appearance integrates the tabs into the page or content structure, without enclosing them in a container.
/// It is dedicated to page navigation and content navigation.
///
/// Unlike ``OUDSTabBar``, these tabs switch between related sections inside a screen.
/// The application displays the content corresponding to `selection` below the tabs.
/// Use justified tabs to share the grid width, or start-aligned tabs to keep the items at the start of the row.
/// Both distributions scroll when the items do not fit.
///
/// ## Code samples
///
/// ```swift
///     @State private var section = 0
///
///     // With tabs defined in an array
///     OUDSLineTabs(selection: $section, tabs: [
///         OUDSTabItem(tag: 0, label: "Tab 1"),
///         OUDSTabItem(tag: 1, label: "Tab 2")
///     ])
///
///     // With tabs defined in a DSL
///     OUDSLineTabs(selection: $section) {
///         OUDSTabItem(tag: 0, label: "Tab 1")
///         OUDSTabItem(tag: 1, label: "Tab 2")
///         OUDSTabItem(tag: 2, label: "Tab 3")
///     }
/// ```
///
/// ## Design documentation
///
/// [unified-design-system.orange.com](https://r.orange.fr/r/S-ouds-doc-line-tabs)
///
/// ## Themes rendering
///
/// ### Orange
///
/// ![Line tabs component in light and dark modes with Orange theme](component_line_tabs_Orange)
///
/// ### Orange Compact
///
/// ![Line tabs component in light and dark modes with Orange Compact theme](component_line_tabs_OrangeCompact)
///
/// ### Sosh
///
/// ![Line tabs component in light and dark modes with Sosh theme](component_line_tabs_Sosh)
///
/// ### Wireframe
///
/// ![Line tabs component in light and dark modes with Wireframe theme](component_line_tabs_Wireframe)
///
/// - SeeAlso: <doc:Tabs>, ``OUDSContainedTabs``, ``OUDSTabItem``
/// - Version: 1.0.0 (Figma component design version)
/// - Since: 4.1.0
@available(iOS 15, macOS 13, tvOS 16, visionOS 1, *)
public struct OUDSLineTabs<Tag: Hashable>: View {

    // MARK: - Properties

    @Binding private var selection: Tag
    private let tabs: [OUDSTabItem<Tag>]
    private let layout: OUDSTabsLayout
    private let distribution: OUDSTabsDistribution
    private let hasDivider: Bool
    private let hasStrongLabel: Bool
    private let hasGridMargin: Bool
    private let hasStickyBackground: Bool

    // MARK: - Initializers

    /// Creates line tabs controlled by a selection binding.
    /// Numbers of `tabs` should be small (less than 8).
    /// Each OUDS tab needs a nonempty label, including asset-only tabs for accessibility.
    ///
    /// ```swift
    ///     @State var selection = 0
    ///
    ///     OUDSLineTabs(selection: $selection, tabs: [
    ///        OUDSTabItem(tag: 0, label: "Tab 1"),
    ///        OUDSTabItem(tag: 1, label: "Tab 2"),
    ///        OUDSTabItem(tag: 2, label: "Tab 3"),
    ///     ])
    /// ```
    ///
    /// - Parameters:
    ///   - selection: The selected tag, owned by the application.
    ///   - tabs: The tabs with unique tags and nonempty labels, in reading order.
    ///   - layout: Text only by default. Asset layouts require an image on every item.
    ///   - distribution: Justified by default. Start-aligned tabs scroll when they do not fit.
    ///   - hasDivider: Whether a divider is displayed below the row. Defaults to `true`.
    ///   - hasStrongLabel: Whether labels use strong typography. Defaults to `true`.
    ///   - hasGridMargin: Whether the row includes the theme's horizontal grid margins. Defaults to `true`.
    ///   - hasStickyBackground: Whether to apply the sticky background and spacing. Only active with grid margins; does not pin the view.
    public init(
        selection: Binding<Tag>,
        tabs: [OUDSTabItem<Tag>],
        layout: OUDSTabsLayout = .textOnly,
        distribution: OUDSTabsDistribution = .justified,
        hasDivider: Bool = true,
        hasStrongLabel: Bool = true,
        hasGridMargin: Bool = true,
        hasStickyBackground: Bool = false)
    {
        _selection = selection
        self.tabs = tabs
        self.layout = layout
        self.distribution = distribution
        self.hasDivider = hasDivider
        self.hasStrongLabel = hasStrongLabel
        self.hasGridMargin = hasGridMargin
        self.hasStickyBackground = hasStickyBackground
    }

    /// Creates line tabs using a data builder.
    /// Numbers of `tabs` should be small (less than 8).
    /// Each OUDS tab needs a nonempty label, including asset-only tabs for accessibility.
    ///
    /// ```swift
    ///     @State var selection = 0
    ///
    ///     OUDSLineTabs(selection: $selection) {
    ///         OUDSTabItem(tag: 0, label: "Tab 1")
    ///         OUDSTabItem(tag: 1, label: "Tab 2")
    ///         OUDSTabItem(tag: 2, label: "Tab 3")
    ///     }
    /// ```
    ///
    /// - Parameters:
    ///   - selection: The selected tag, owned by the application.
    ///   - layout: Text only by default. Asset layouts require an image on every item.
    ///   - distribution: Justified by default. Start-aligned tabs scroll when they do not fit.
    ///   - hasDivider: Whether a divider is displayed below the row. Defaults to `true`.
    ///   - hasStrongLabel: Whether labels use strong typography. Defaults to `true`.
    ///   - hasGridMargin: Whether the row includes the theme's horizontal grid margins. Defaults to `true`.
    ///   - hasStickyBackground: Whether to apply the sticky background and spacing. Only active with grid margins; does not pin the view.
    ///   - tabs: The tabs  with unique tags and nonempty labels, in reading order.
    public init(
        selection: Binding<Tag>,
        layout: OUDSTabsLayout = .textOnly,
        distribution: OUDSTabsDistribution = .justified,
        hasDivider: Bool = true,
        hasStrongLabel: Bool = true,
        hasGridMargin: Bool = true,
        hasStickyBackground: Bool = false,
        @OUDSTabItemsBuilder<Tag> tabs: () -> [OUDSTabItem<Tag>])
    {
        self.init(
            selection: selection,
            tabs: tabs(),
            layout: layout,
            distribution: distribution,
            hasDivider: hasDivider,
            hasStrongLabel: hasStrongLabel,
            hasGridMargin: hasGridMargin,
            hasStickyBackground: hasStickyBackground)
    }

    // MARK: - Body

    /// The themed group of line tabs.
    public var body: some View {
        Tabs(
            selection: $selection,
            items: tabs,
            appearance: .line,
            layout: layout,
            distribution: distribution,
            hasDivider: hasDivider,
            hasStrongLabel: hasStrongLabel,
            hasGridMargin: hasGridMargin,
            hasStickyBackground: hasStickyBackground)
            .componentDebugOverlay()
    }
}
#endif
