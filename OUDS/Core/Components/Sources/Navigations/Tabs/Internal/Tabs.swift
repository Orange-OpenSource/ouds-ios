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

enum TabsAppearance {
    case line, contained
}

struct Tabs<Tag: Hashable>: View {
    @Binding var selection: Tag
    let items: [OUDSTabItem<Tag>]
    let appearance: TabsAppearance
    let layout: OUDSTabsLayout
    var distribution: OUDSTabsDistribution = .justified
    let hasDivider: Bool
    let hasStrongLabel: Bool
    var hasGridMargin = true
    var hasStickyBackground = false

    @State private var contentHeight: CGFloat = 0
    @State private var availableWidth: CGFloat = 0
    @State private var measurements: [Tag: TabItemMeasurement] = [:]

    @Environment(\.theme) private var theme
    @Environment(\.horizontalSizeClass) private var sizeClass
    @Environment(\.oudsHorizontalSizeClass) private var gridSizeClass
    @Environment(\.skeletonState) private var skeletonState

    var body: some View {
        if !items.isEmpty {
            distributedRow
                .frame(maxWidth: hasGridMargin ? .infinity : preferredWidth ?? .infinity)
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
                .onPreferenceChange(TabContentHeight.self) { contentHeight = $0 }
                .onPreferenceChange(TabsAvailableWidth.self) { availableWidth = $0 }
                .onPreferenceChange(TabMeasurements<Tag>.self) { measurements = $0 }
        }
    }

    @ViewBuilder private var distributedRow: some View {
        switch distribution {
        case .justified:
            row(allocations: allocations(within: availableWidth))
        case let .startAligned(showsPreviousButton, showsNextButton):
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
                row(allocations: allocations(within: viewportWidth), scrollSpace: coordinateSpace)
            }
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
                          allocation: allocations[item.tag],
                          contentHeight: contentHeight)
                {
                    activate(item.tag)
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
    }

    private var preferredWidth: CGFloat? {
        let measured = items.compactMap { measurements[$0.tag] }
        guard measured.count == items.count else { return nil }
        return measured.reduce(spacing * CGFloat(max(0, items.count - 1))) { width, header in
            width + max(theme.sizes.minInteractiveAreaDefault, header.preferredWidth)
        }
    }

    private func allocations(within width: CGFloat) -> [Tag: TabItemAllocation] {
        let measured = items.compactMap { measurements[$0.tag] }
        guard width > 0, measured.count == items.count else { return [:] }
        let allocations = switch distribution {
        case .justified:
            TabWidthAllocation.calculate(width: width, spacing: spacing, items: measured)
        case .startAligned:
            measured.flatMap { header in
                let itemWidth = min(width, max(theme.sizes.minInteractiveAreaDefault, header.preferredWidth))
                return TabWidthAllocation.calculate(width: itemWidth, spacing: 0, items: [header])
            }
        }
        return Dictionary(uniqueKeysWithValues: zip(items.map(\.tag), allocations))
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

    func activate(_ tag: Tag) {
        guard let item = items.first(where: { $0.tag == tag }), item.isEnabled else { return }
        switch item.type {
        case .default:
            selection = tag
        case let .expand(isExpanded):
            isExpanded.wrappedValue.toggle()
        }
    }
}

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

private struct TabsAvailableWidth: PreferenceKey {
    static var defaultValue: CGFloat { 0 }

    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) { value = max(value, nextValue()) }
}
#endif
