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

/// A group of contained tabs, separating related sections using backgrounds and borders.
/// Allows users to switch between related views or sections within a defined container or content area.
/// Its contained appearance visually groups the tabs within a shared container, clearly separating them from the surrounding content.
/// It is dedicated to content navigation.
///
/// The application owns the selection and displays its associated content. Uses the
/// same item model and selection semantics as ``OUDSLineTabs``. Unlike a segmented
/// control, tabs navigate between content sections rather than changing a setting.
/// Use justified tabs to share the grid width, or start-aligned tabs to keep the items at the start of the row.
/// Both distributions scroll when the items do not fit.
///
/// ## Code samples
///
/// ```swift
///     @State private var section = 0
///
///     // With tabs defined in an array
///     OUDSContainedTabs(selection: $section, tabs: [
///         OUDSTabItem(tag: 0, label: "Tab 1"),
///         OUDSTabItem(tag: 1, label: "Tab 2")
///     ])
///
///     // With tabs defined in a DSL
///     OUDSContainedTabs(selection: $section) {
///         OUDSTabItem(tag: 0, label: "Tab 1")
///         OUDSTabItem(tag: 1, label: "Tab 2")
///         OUDSTabItem(tag: 2, label: "Tab 3")
///     }
/// ```
///
/// ## Design documentation
///
/// [unified-design-system.orange.com](https://r.orange.fr/r/S-ouds-doc-contained-tabs)
///
/// ## Themes rendering
///
/// ### Orange
///
/// ![Line tabs component in light and dark modes with Orange theme](component_lineTabs_Orange)
///
/// ### Orange Compact
///
/// ![Line tabs component in light and dark modes with Orange Compact theme](component_lineTabs_OrangeCompact)
///
/// ### Sosh
///
/// ![Line tabs component in light and dark modes with Sosh theme](component_lineTabs_Sosh)
///
/// ### Wireframe
///
/// ![Line tabs component in light and dark modes with Wireframe theme](component_lineTabs_Wireframe)
///
/// - SeeAlso: <doc:Tabs>, ``OUDSLineTabs``, ``OUDSTabItem``
/// - Version: 1.0.0 (Figma component design version)
/// - Since: 4.1.0
@available(iOS 15, macOS 13, tvOS 16, visionOS 1, *)
public struct OUDSContainedTabs<Tag: Hashable>: View {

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

    /// Creates contained tabs controlled by a selection binding.
    /// Numbers of `tabs` should be short (less than 8).
    /// Each OUDS tab needs a nonempty label, including asset-only tabs for accessibility.
    ///
    /// ```swift
    ///     @State var selection = 0
    ///
    ///     OUDSContainedTabs(selection: $selection, tabs: [
    ///        OUDSTabItem(tag: 0, label: "Tab 1"),
    ///        OUDSTabItem(tag: 1, label: "Tab 2"),
    ///        OUDSTabItem(tag: 2, label: "Tab 3"),
    ///     ])
    /// ```
    ///
    /// - Parameters:
    ///   - selection: The selected tag, owned by the application.
    ///   - tabs: Up to eight items with unique tags and nonempty labels, in reading order.
    ///   - layout: Text only by default. Asset layouts require an image on every item.
    ///   - distribution: Justified by default. Start-aligned tabs scroll when they do not fit.
    ///   - hasDivider: Set to `false` to hide the bottom divider. By default, the divider follows the theme.
    ///   - hasStrongLabel: Whether labels use strong typography. Defaults to `true`.
    ///   - hasGridMargin: Whether the row includes the theme's horizontal grid margins. Defaults to `true`.
    ///   - hasStickyBackground: Whether to apply sticky styling, only with grid margins. Does not pin the view.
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

    /// Creates contained tabs using a data builder.
    /// Numbers of `tabs` should be short (less than 8).
    /// Each OUDS tab needs a nonempty label, including asset-only tabs for accessibility.
    ///
    /// ```swift
    ///     @State var selection = 0
    ///
    ///     OUDSContainedTabs(selection: $selection) {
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

    /// The themed group of contained tabs.
    public var body: some View {
        Tabs(
            selection: $selection,
            items: tabs,
            appearance: .contained,
            layout: layout,
            distribution: distribution,
            hasDivider: hasDivider,
            hasStrongLabel: hasStrongLabel,
            hasGridMargin: hasGridMargin,
            hasStickyBackground: hasStickyBackground)
    }
}
#endif
