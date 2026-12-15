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
import OUDSFoundations
import OUDSThemesContract
import SwiftUI

// MARK: - Tabs Appearance

enum TabsAppearance {
    case line, contained
}

// MARK: - Tabs

struct Tabs<Tag: Hashable>: View {

    // MARK: Properties

    @Binding var selection: Tag
    let items: [OUDSTabItem<Tag>]
    let appearance: TabsAppearance
    let layout: OUDSTabsLayout
    let distribution: OUDSTabsDistribution
    let hasDivider: Bool
    let hasStrongLabel: Bool
    let hasGridMargin: Bool
    let hasStickyBackground: Bool

    @State private var availableWidth: CGFloat = 0
    @State private var measurements: [Tag: TabItemMeasurement] = [:]

    @Environment(\.theme) private var theme
    @Environment(\.skeletonState) private var skeletonState
    @Environment(\.horizontalSizeClass) private var sizeClass
    @Environment(\.oudsHorizontalSizeClass) private var gridSizeClass

    // MARK: Body

    var body: some View {
        if !items.isEmpty {
            distributedRow
                // Measure the justified viewport even when the row's intrinsic width is larger.
                .frame(minWidth: distribution == .justified ? 0 : nil,
                       maxWidth: hasGridMargin ? .infinity : preferredWidth ?? .infinity)
                .background {
                    GeometryReader { geometry in
                        Color.clear.preference(key: TabsAvailableWidth.self, value: geometry.size.width)
                    }
                }
                .padding(.horizontal, distribution == .justified ? gridMargin : 0)
                .modifier(TabsDivider(appearance: appearance, isVisible: hasDivider))
                .modifier(TabsStickyStyle(appearance: appearance, isEnabled: usesStickyStyle))
                .skeleton()
                .disabled(skeletonState != nil)
                .allowsHitTesting(skeletonState == nil)
                .accessibilityElement(children: .contain)
                .accessibilityHidden(skeletonState != nil)
                .frame(maxWidth: .infinity)
                .onPreferenceChange(TabsAvailableWidth.self) { availableWidth = $0 }
                .onPreferenceChange(TabMeasurements<Tag>.self) { measurements = $0 }
        }
    }

    // MARK: Computer properties

    @ViewBuilder private var distributedRow: some View {
        switch distribution {
        case .justified:
            switch justifiedLayout {
            case let .fits(allocations):
                row(allocations: allocationsByTag(allocations))
            case .needsScrolling:
                // The justified viewport is already inset by the parent.
                scrollingRow(gridMargin: 0, showsPreviousButton: false, showsNextButton: false)
            }
        case let .startAligned(showsPreviousButton, showsNextButton):
            scrollingRow(gridMargin: gridMargin, showsPreviousButton: showsPreviousButton, showsNextButton: showsNextButton)
        }
    }

    private var orderedMeasurements: [TabItemMeasurement] {
        let measured = items.compactMap { measurements[$0.tag] }
        return measured.count == items.count ? measured : []
    }

    private var justifiedLayout: TabWidthAllocation.Result {
        guard availableWidth > 0 else { return .fits([]) }
        return TabWidthAllocation.calculate(width: availableWidth, spacing: spacing, items: orderedMeasurements)
    }

    private var preferredWidth: CGFloat? {
        let measured = orderedMeasurements
        guard !measured.isEmpty else { return nil }
        return measured.reduce(spacing * CGFloat(max(0, items.count - 1))) { width, header in
            width + max(theme.sizes.minInteractiveAreaDefault, header.preferredWidth)
        }
    }

    private var spacing: CGFloat {
        if appearance == .contained {
            return sizeClass == .compact
                ? theme.containedTabs.spaceColumnGapTabsContainerMobile
                : theme.containedTabs.spaceColumnGapTabsContainerTablet
        }
        switch distribution {
        case .justified:
            return theme.lineTabs.spaceColumnGapTabsContainerJustified
        case .startAligned:
            return sizeClass == .compact
                ? theme.lineTabs.spaceColumnGapTabsContainerLeftAlignedMobile
                : theme.lineTabs.spaceColumnGapTabsContainerLeftAlignedTablet
        }
    }

    private var usesStickyStyle: Bool { hasGridMargin && hasStickyBackground }

    private var gridMargin: CGFloat { hasGridMargin ? theme.gridMargin(for: gridSizeClass) : 0 }

    // MARK: Helpers

    private func scrollingRow(gridMargin: CGFloat, showsPreviousButton: Bool, showsNextButton: Bool) -> some View {
        TabsScrollRow(
            tags: items.map(\.tag),
            selection: selection,
            width: availableWidth,
            preferredWidth: preferredWidth,
            gridMargin: gridMargin,
            showsPreviousButton: showsPreviousButton,
            showsNextButton: showsNextButton,
            hasStickyBackground: usesStickyStyle)
        { viewportWidth, coordinateSpace in
            row(allocations: scrollingAllocations(maximumWidth: distribution == .justified ? nil : viewportWidth),
                scrollSpace: coordinateSpace)
        }
    }

    private func row(allocations: [Tag: TabItemAllocation], scrollSpace: Namespace.ID? = nil) -> some View {
        HStack(alignment: .bottom, spacing: spacing) {
            ForEach(items, id: \.tag) { item in
                let selected = selection == item.tag
                TabButton(item: item,
                          selected: selected,
                          appearance: appearance,
                          layout: layout,
                          hasStrongLabel: hasStrongLabel,
                          allocation: allocations[item.tag])
                {
                    select(item.tag)
                }
                .frame(width: allocations[item.tag]?.width)
                .anchorPreference(key: TabsDividerBounds.self, value: .bounds) {
                    appearance == .contained && hasDivider && selected ? [.selection: $0] : [:]
                }
                .background {
                    if let scrollSpace {
                        GeometryReader { geometry in
                            Color.clear.preference(key: TabScrollFrames<Tag>.self, value: [item.tag: geometry.frame(in: .named(scrollSpace))])
                        }
                    }
                }
            }
        }
        // Let the tallest tab determine the height the other tabs fill.
        .fixedSize(horizontal: false, vertical: true)
    }

    private func scrollingAllocations(maximumWidth: CGFloat?) -> [Tag: TabItemAllocation] {
        guard (maximumWidth ?? .infinity) > 0 else { return [:] }
        return allocationsByTag(TabWidthAllocation.scrolling(items: orderedMeasurements,
                                                             minimumWidth: theme.sizes.minInteractiveAreaDefault,
                                                             maximumWidth: maximumWidth))
    }

    private func allocationsByTag(_ allocations: [TabItemAllocation]) -> [Tag: TabItemAllocation] {
        Dictionary(uniqueKeysWithValues: zip(items.map(\.tag), allocations))
    }

    func select(_ tag: Tag) {
        guard let item = items.first(where: { $0.tag == tag }), item.isEnabled else { return }
        selection = item.tag
    }
}

// MARK: Tabs Sticky Style

/// Sticky styling only changes the surface. The host decides whether to pin the row.
private struct TabsStickyStyle: ViewModifier {

    let appearance: TabsAppearance
    let isEnabled: Bool

    @Environment(\.theme) private var theme

    @ViewBuilder func body(content: Content) -> some View {
        if isEnabled {
            content
                .padding(.top, appearance == .line ? theme.lineTabs.spacePaddingBlockTopStickyContainer : theme.containedTabs.spacePaddingBlockTopStickyContainer)
                .padding(.bottom, appearance == .line ? theme.spaces.fixedNone : theme.containedTabs.spacePaddingBlockBottomStickyContainer)
                .background(theme.colors.overlaySticky)
                .shadow(theme.elevations.sticky)
        } else {
            content
        }
    }
}

// MARK: - Tabs Available Width

private struct TabsAvailableWidth: PreferenceKey {
    static var defaultValue: CGFloat { 0 }

    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) { value = max(value, nextValue()) }
}
#endif
