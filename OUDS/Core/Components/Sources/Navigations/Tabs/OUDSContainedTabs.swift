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
///
/// The application owns the selection and displays its associated content. Uses the
/// same item model and selection semantics as ``OUDSLineTabs``. Unlike a segmented
/// control, tabs navigate between content sections rather than changing a setting.
/// Use justified tabs to fill the grid, or start-aligned tabs to scroll horizontally
/// when the items do not fit. Expandable items let the app display additional content.
///
/// ```swift
/// OUDSContainedTabs(selection: $section, tabs: [
///     OUDSTabItem(tag: 0, label: "Overview"),
///     OUDSTabItem(tag: 1, label: "Details")
/// ])
/// ```
///
/// - SeeAlso: <doc:Tabs>, ``OUDSLineTabs``, ``OUDSTabItem``
@available(iOS 15, macOS 13, tvOS 16, visionOS 1, *)
public struct OUDSContainedTabs<Tag: Hashable>: View {
    @Binding private var selection: Tag
    private let tabs: [OUDSTabItem<Tag>]
    private let layout: OUDSTabsLayout
    private let distribution: OUDSTabsDistribution
    private let hasDivider: Bool
    private let hasStrongLabel: Bool
    private let hasGridMargin: Bool
    private let hasStickyBackground: Bool

    /// Creates contained tabs controlled by a selection binding.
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
        TabsValidation.validate(tabs, layout: layout)
        _selection = selection
        self.tabs = tabs
        self.layout = layout
        self.distribution = distribution
        self.hasDivider = hasDivider
        self.hasStrongLabel = hasStrongLabel
        self.hasGridMargin = hasGridMargin
        self.hasStickyBackground = hasStickyBackground
    }

    /// Creates contained tabs using a data builder. Supports items, arrays,
    /// conditions and Swift `for` loops. The same limits and options as the array initializer apply.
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
