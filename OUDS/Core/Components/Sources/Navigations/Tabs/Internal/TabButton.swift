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
import OUDSThemesContract
import OUDSTokensSemantic
import SwiftUI

// MARK: - Tab Button

struct TabButton<Tag: Hashable>: View {

    // MARK: Properties

    let item: OUDSTabItem<Tag>
    let selected: Bool
    let appearance: TabsAppearance
    let layout: OUDSTabsLayout
    let hasStrongLabel: Bool
    let allocation: TabItemAllocation?
    let action: () -> Void

    @FocusState private var isFocused: Bool

    @Environment(\.theme) private var theme
    @Environment(\.horizontalSizeClass) private var sizeClass

    // MARK: Body

    var body: some View {
        OUDSInteractionButton(action: action) { interaction in
            tabContent(for: interaction)
        }
        .disabled(!item.isEnabled)
        .focused($isFocused)
        .frame(maxWidth: .infinity)
        .accessibilityLabel(accessibleLabel)
        .accessibilityAddTraits(selected ? [.isSelected] : [])
    }

    // MARK: Computed properties

    private var accessibleLabel: String {
        var parts = [item.label.rawValue]
        if let description = item.description { parts.append(description.rawValue) }
        if let trailing = item.trailing { parts.append(trailing.accessibilityLabel) }
        return parts.filter { !$0.isEmpty }.joined(separator: ", ")
    }

    private var displayedImage: OUDSImage? { layout.hasAsset ? item.image : nil }

    private var imageBadge: OUDSTabItemTrailing.Badge? {
        guard displayedImage != nil, case let .badge(badge)? = item.trailing else { return nil }
        return badge
    }

    private var contentPadding: EdgeInsets {
        let blockPadding: CGFloat = appearance == .line ? theme.lineTabs.spacePaddingBlockTab : theme.containedTabs.spacePaddingBlockTab
        let inlinePadding = allocation.map { (leading: $0.leadingPadding, trailing: $0.trailingPadding) } ?? preferredInlinePadding
        return EdgeInsets(top: blockPadding, leading: inlinePadding.leading, bottom: blockPadding, trailing: inlinePadding.trailing)
    }

    private var preferredInlinePadding: (leading: CGFloat, trailing: CGFloat) {
        let compact = sizeClass == .compact
        let hasLeadingAsset = layout == .textLeadingAsset
        let hasTrailingIndicator = item.trailing != nil

        if appearance == .contained {
            let standard = compact ? theme.containedTabs.spacePaddingInlineTabMobile : theme.containedTabs.spacePaddingInlineTabTablet
            let iconStart = compact ? theme.containedTabs.spacePaddingInlineTabIconStartMobile : theme.containedTabs.spacePaddingInlineTabIconStartTablet
            let indicatorEnd = compact ? theme.containedTabs.spacePaddingInlineTabIndicatorEndMobile : theme.containedTabs.spacePaddingInlineTabIndicatorEndTablet
            return (hasLeadingAsset ? iconStart : standard, hasTrailingIndicator ? indicatorEnd : standard)
        }

        if layout == .textTopAsset || layout == .assetOnly {
            let vertical = compact ? theme.lineTabs.spacePaddingInlineTabVerticalMobile : theme.lineTabs.spacePaddingInlineTabVerticalTablet
            return (vertical, vertical)
        }

        let standard = compact ? theme.lineTabs.spacePaddingInlineTabHorizontalMobile : theme.lineTabs.spacePaddingInlineTabHorizontalTablet
        let iconStart = compact ? theme.lineTabs.spacePaddingInlineTabHorizontalIconStartMobile : theme.lineTabs.spacePaddingInlineTabHorizontalIconStartTablet
        let indicatorEnd = compact ? theme.lineTabs.spacePaddingInlineTabHorizontalIndicatorEndMobile : theme.lineTabs.spacePaddingInlineTabHorizontalIndicatorEndTablet
        return (hasLeadingAsset ? iconStart : standard, hasTrailingIndicator ? indicatorEnd : standard)
    }

    private var headerMeasurement: some View {
        let padding = preferredInlinePadding
        return content(descriptionColor: nil)
            .fixedSize(horizontal: true, vertical: true)
            .hidden()
            .background {
                GeometryReader { geometry in
                    Color.clear.preference(key: TabMeasurements<Tag>.self, value: [
                        item.tag: TabItemMeasurement(
                            contentWidth: geometry.size.width.rounded(.up),
                            leadingPadding: padding.leading,
                            trailingPadding: padding.trailing),
                    ])
                }
            }
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }

    @ViewBuilder
    private var image: some View {
        if let displayedImage {
            ZStack(alignment: .topTrailing) {
                OUDSScaledIcon(
                    image: displayedImage,
                    size: sizeClass == .compact
                        ? theme.sizes.iconWithBodyLargeSizeMediumMobile
                        : theme.sizes.iconWithBodyLargeSizeMediumTablet)

                if let imageBadge {
                    // Center the badge on the image's corner and include its overhang in the layout.
                    badge(imageBadge)
                        .fixedSize()
                        .alignmentGuide(.top) { $0[VerticalAlignment.center] }
                        .alignmentGuide(.trailing) { $0[HorizontalAlignment.center] }
                }
            }
            .accessibilityHidden(true)
        }
    }

    private var labelRow: some View {
        HStack(spacing: theme.spaces.columnGap2xsmall) {
            text(item.label)
                .font(hasStrongLabel ? theme.fonts.bodyStrongLarge : theme.fonts.bodyDefaultLarge)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
                .layoutPriority(1)
            inlineTrailing
        }
    }

    @ViewBuilder
    private var inlineTrailing: some View {
        if let trailing = item.trailing, imageBadge == nil {
            Group {
                switch trailing {
                case let .badge(value):
                    badge(value)
                case let .tag(tag):
                    tag
                }
            }
            .padding(.leading, theme.spaces.columnGap2xsmall)
            .fixedSize(horizontal: false, vertical: true)
        }
    }

    // MARK: Helpers

    private func tabContent(for interaction: OUDSButtonInteractionState) -> some View {
        let style = TabStyle(appearance: appearance,
                             selected: selected,
                             interaction: interaction,
                             isFocused: isFocused,
                             usesMinimumWidth: allocation == nil)
        let descriptionColor = layout.hasText && item.description != nil
            ? style.contentColor(in: theme, forDescription: true)
            : nil

        return content(descriptionColor: descriptionColor)
            .fixedSize(horizontal: false, vertical: true)
            .padding(contentPadding)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .modifier(style)
            .overlay(alignment: .topLeading) { headerMeasurement }
            .contentShape(Rectangle())
            .accessibilityHidden(true)
    }

    @ViewBuilder
    private func badge(_ value: OUDSTabItemTrailing.Badge) -> some View {
        switch value {
        case let .standard(label, status):
            OUDSBadgeStandard(accessibilityLabel: label, status: status, size: .extraSmall)
        case let .count(count, label, status):
            OUDSBadgeCount(count, accessibilityLabel: label, status: status, size: .medium)
        }
    }

    @ViewBuilder
    private func content(descriptionColor: MultipleColorSemanticToken?) -> some View {
        if layout == .assetOnly {
            HStack(spacing: theme.spaces.columnGap2xsmall) {
                image
                inlineTrailing
            }
        } else if layout == .textTopAsset {
            VStack(spacing: theme.spaces.rowGap3xsmall) {
                image
                texts(descriptionColor: descriptionColor)
            }
        } else { // .textLeadingAsset or .textOnly
            HStack(spacing: theme.spaces.columnGapXsmall) {
                image
                texts(descriptionColor: descriptionColor)
                    .layoutPriority(1)
            }
        }
    }

    private func texts(descriptionColor: MultipleColorSemanticToken?) -> some View {
        VStack(spacing: theme.spaces.fixedNone) {
            labelRow
            if let descriptionColor, let description = item.description {
                text(description)
                    .bodyDefaultSmall(theme)
                    .foregroundColor(descriptionColor)
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .fixedSize(horizontal: false, vertical: true)
        .multilineTextAlignment(.center)
    }

    private func text(_ content: OUDSTextualContent) -> Text {
        switch content {
        case let .raw(value):
            Text(verbatim: value)
        case let .localized(key, tableName, bundle):
            Text(key, tableName: tableName, bundle: bundle)
        case let .rich(value):
            Text(value)
        }
    }
}

// MARK: - Tab Measurements

/// Intrinsic header widths and preferred paddings, keyed by tab tag.
struct TabMeasurements<Tag: Hashable>: PreferenceKey {
    static var defaultValue: [Tag: TabItemMeasurement] { [:] }

    static func reduce(value: inout [Tag: TabItemMeasurement], nextValue: () -> [Tag: TabItemMeasurement]) {
        value.merge(nextValue(), uniquingKeysWith: { _, latest in latest })
    }
}
#endif
