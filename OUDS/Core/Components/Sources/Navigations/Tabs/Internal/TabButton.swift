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
import SwiftUI

struct TabButton<Tag: Hashable>: View {
    let item: OUDSTabItem<Tag>
    let selected: Bool
    let appearance: TabsAppearance
    let layout: OUDSTabsLayout
    let hasStrongLabel: Bool
    let allocation: TabItemAllocation?
    let contentHeight: CGFloat
    let action: () -> Void

    @Environment(\.theme) private var theme
    @Environment(\.horizontalSizeClass) private var sizeClass
    @FocusState private var isFocused: Bool
    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        OUDSInteractionButton(action: action) { interaction in
            let style = TabStyle(
                theme: theme,
                appearance: appearance,
                selected: selected,
                interaction: interaction,
                isFocused: isFocused)
            VStack(spacing: style.indicatorGap) {
                if appearance == .contained {
                    currentIndicator(style).zIndex(1)
                }

                content(includesDescription: true)
                    // Measure the full multiline content before equalizing tab heights.
                    // Applying this only to Text can let its stack compress and clip it.
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.vertical, style.blockPadding)
                    .padding(.leading, allocation?.leadingPadding ?? preferredLeadingPadding)
                    .padding(.trailing, allocation?.trailingPadding ?? preferredTrailingPadding)
                    .background {
                        GeometryReader { geometry in
                            Color.clear.preference(key: TabContentHeight.self, value: geometry.size.height)
                        }
                    }
                    .frame(minHeight: contentHeight)
                    .frame(maxWidth: .infinity)

                if appearance == .line {
                    currentIndicator(style)
                }
            }
            .frame(
                minWidth: allocation == nil ? theme.sizes.minInteractiveAreaDefault : nil,
                minHeight: theme.sizes.minInteractiveAreaDefault)
            .overlay(alignment: .topLeading) { headerMeasurement }
            .foregroundColor(style.contentColor)
            .background(style.backgroundColor)
            .overlay { TabBorder(style: style) }
            .clipShape(TabShape(topRadius: style.topRadius, bottomRadius: style.bottomRadius))
            .overlay {
                if isFocused, interaction != .disabled {
                    TabShape(topRadius: style.topRadius, bottomRadius: style.bottomRadius)
                        .stroke(theme.colors.borderFocus.color(for: colorScheme), lineWidth: theme.borders.widthFocus)
                        .padding(theme.borders.widthFocus / 2)
                }
            }
            .contentShape(Rectangle())
            .accessibilityHidden(true)
        }
        .disabled(!item.isEnabled)
        .focused($isFocused)
        .frame(maxWidth: .infinity)
        .accessibilityLabel(accessibleLabel)
        .accessibilityAddTraits(selected ? [.isSelected] : [])
        .accessibilityValue(expansionStateLabel)
        .modifier(TabIdentifier(identifier: item.accessibilityIdentifier))
    }

    private func currentIndicator(_ style: TabStyle) -> some View {
        TabShape(topRadius: style.indicatorTopRadius, bottomRadius: style.indicatorBottomRadius)
            .fill(style.indicatorColor)
            .frame(height: style.indicatorHeight)
            .opacity(style.indicatorOpacity)
    }

    private var headerMeasurement: some View {
        content(includesDescription: false)
            .fixedSize(horizontal: true, vertical: true)
            .hidden()
            .background {
                GeometryReader { geometry in
                    Color.clear.preference(key: TabMeasurements<Tag>.self, value: [
                        item.tag: TabItemMeasurement(
                            contentWidth: geometry.size.width.rounded(.up),
                            leadingPadding: preferredLeadingPadding,
                            trailingPadding: preferredTrailingPadding),
                    ])
                }
            }
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }

    /// Measuring this same layout without its description keeps the header and its
    /// accessories in view while letting the description wrap under the label.
    @ViewBuilder private func content(includesDescription: Bool) -> some View {
        if layout == .assetOnly {
            HStack(spacing: theme.spaces.columnGap2xsmall) {
                image
                trailing
                disclosureIndicator
            }
        } else if layout == .textAndTopAsset {
            VStack(spacing: theme.spaces.rowGap3xsmall) {
                image
                texts(includesDescription: includesDescription)
            }
        } else {
            HStack(spacing: theme.spaces.columnGapXsmall) {
                image
                texts(includesDescription: includesDescription)
                    .layoutPriority(1)
            }
        }
    }

    @ViewBuilder private var image: some View {
        if layout.hasAsset, let image = item.image {
            OUDSScaledIcon(
                image: image,
                size: sizeClass == .compact
                    ? theme.sizes.iconWithBodyLargeSizeMediumMobile
                    : theme.sizes.iconWithBodyLargeSizeMediumTablet)
                .accessibilityHidden(true)
        }
    }

    private func texts(includesDescription: Bool) -> some View {
        VStack(spacing: theme.spaces.fixedNone) {
            labelRow
            if includesDescription, let description = item.description {
                text(description)
                    .bodyDefaultSmall(theme)
                    .lineLimit(nil)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .fixedSize(horizontal: false, vertical: true)
        .multilineTextAlignment(.center)
    }

    private var labelRow: some View {
        HStack(spacing: theme.spaces.columnGap2xsmall) {
            text(item.label)
                .font(hasStrongLabel ? theme.fonts.bodyStrongLarge : theme.fonts.bodyDefaultLarge)
                .lineLimit(nil)
                .fixedSize(horizontal: false, vertical: true)
                .layoutPriority(1)
            trailing
            disclosureIndicator
        }
    }

    @ViewBuilder private var disclosureIndicator: some View {
        if case let .expand(isExpanded) = item.type {
            OUDSScaledIcon(
                image: OUDSImage(asset: Image(decorative: "Component-list-item-next", bundle: theme.resourcesBundle), renderingMode: .template),
                size: sizeClass == .compact ? theme.sizes.iconWithBodyLargeSizeSmallMobile : theme.sizes.iconWithBodyLargeSizeSmallTablet)
                .rotationEffect(.degrees(isExpanded.wrappedValue ? -90 : 90))
                .environment(\.layoutDirection, .leftToRight)
                .accessibilityHidden(true)
        }
    }

    private var preferredLeadingPadding: CGFloat { inlinePadding(hasAccessory: layout == .textAndLeadingAsset) }
    private var preferredTrailingPadding: CGFloat {
        let hasAccessory = switch item.type {
        case .default:
            item.trailing != nil
        case .expand:
            true
        }
        return inlinePadding(hasAccessory: hasAccessory, isTrailing: true)
    }

    @ViewBuilder private var trailing: some View {
        if let trailing = item.trailing {
            Group {
                switch trailing {
                case let .badge(.standard(label, status)):
                    OUDSBadgeStandard(accessibilityLabel: label, status: status, size: .extraSmall)
                case let .badge(.count(count, label, status)):
                    OUDSBadgeCount(count, accessibilityLabel: label, status: status, size: .medium)
                case let .tag(tag):
                    tag
                }
            }
            .padding(.leading, theme.spaces.columnGap2xsmall)
            .fixedSize(horizontal: false, vertical: true)
        }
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

    private var accessibleLabel: String {
        var parts = [item.label.rawValue]
        if let description = item.description { parts.append(description.rawValue) }
        if let trailing = item.trailing { parts.append(trailing.accessibilityLabel) }
        return parts.filter { !$0.isEmpty }.joined(separator: ", ")
    }

    private var expansionStateLabel: Text {
        guard case let .expand(isExpanded) = item.type else { return Text(verbatim: "") }
        return isExpanded.wrappedValue
            ? Text("core_tabs_expanded_a11y", bundle: .module)
            : Text("core_tabs_collapsed_a11y", bundle: .module)
    }

    private func inlinePadding(hasAccessory: Bool, isTrailing: Bool = false) -> CGFloat {
        let compact = sizeClass == .compact
        if appearance == .contained {
            if hasAccessory {
                if isTrailing {
                    return compact ? theme.containedTabs.spacePaddingInlineTabIndicatorEndMobile : theme.containedTabs
                        .spacePaddingInlineTabIndicatorEndTablet
                }
                return compact ? theme.containedTabs.spacePaddingInlineTabIconStartMobile : theme.containedTabs.spacePaddingInlineTabIconStartTablet
            }
            return compact ? theme.containedTabs.spacePaddingInlineTabMobile : theme.containedTabs.spacePaddingInlineTabTablet
        }
        if layout == .textAndTopAsset || layout == .assetOnly {
            return compact ? theme.lineTabs.spacePaddingInlineTabVerticalMobile : theme.lineTabs.spacePaddingInlineTabVerticalTablet
        }
        if hasAccessory {
            if isTrailing {
                return compact ? theme.lineTabs.spacePaddingInlineTabHorizontalIndicatorEndMobile : theme.lineTabs
                    .spacePaddingInlineTabHorizontalIndicatorEndTablet
            }
            return compact ? theme.lineTabs.spacePaddingInlineTabHorizontalIconStartMobile : theme.lineTabs
                .spacePaddingInlineTabHorizontalIconStartTablet
        }
        return compact ? theme.lineTabs.spacePaddingInlineTabHorizontalMobile : theme.lineTabs.spacePaddingInlineTabHorizontalTablet
    }
}

private struct TabIdentifier: ViewModifier {
    let identifier: String?

    @ViewBuilder func body(content: Content) -> some View {
        if let identifier { content.accessibilityIdentifier(identifier) } else { content }
    }
}

struct TabContentHeight: PreferenceKey {
    static var defaultValue: CGFloat { 0 }

    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = max(value, nextValue())
    }
}

struct TabMeasurements<Tag: Hashable>: PreferenceKey {
    static var defaultValue: [Tag: TabItemMeasurement] { [:] }

    static func reduce(value: inout [Tag: TabItemMeasurement], nextValue: () -> [Tag: TabItemMeasurement]) {
        value.merge(nextValue(), uniquingKeysWith: { _, latest in latest })
    }
}
#endif
