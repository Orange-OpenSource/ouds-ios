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

// MARK: - Tabs Scroll Row

struct TabsScrollRow<Tag: Hashable, Content: View>: View {

    let tags: [Tag]
    let selection: Tag
    let width: CGFloat
    let preferredWidth: CGFloat?
    let gridMargin: CGFloat
    let showsPreviousButton: Bool
    let showsNextButton: Bool
    let hasStickyBackground: Bool
    @ViewBuilder let content: (CGFloat, Namespace.ID?) -> Content

    @Namespace private var coordinateSpace // To compute easily scrolls, for a relative 2D reference
    @State private var frames: [Tag: CGRect] = [:]
    @ScaledMetric private var iconScale: CGFloat = 1

    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.layoutDirection) private var layoutDirection

    // MARK: Body

    var body: some View {
        scrollRow(targets: targets)
    }

    // MARK: Computed properties

    private var showsPrevious: Bool {
        reservesSpaceForControls && showsPreviousButton
    }

    private var showsNext: Bool {
        reservesSpaceForControls && showsNextButton
    }

    private var leadingInset: CGFloat {
        showsPrevious ? buttonWidth : gridMargin
    }

    private var trailingInset: CGFloat {
        showsNext ? buttonWidth : gridMargin
    }

    private var viewportWidth: CGFloat {
        max(0, width - leadingInset - trailingInset)
    }

    private var targets: TabScrollTargets<Tag> {
        TabScrollTargets(tags: tags, frames: frames, width: viewportWidth, layoutDirection: layoutDirection)
    }

    private var buttonWidth: CGFloat {
        let iconWidth = theme.button.sizeIconOnlyDefault * iconScale + 2 * theme.button.spaceInsetIconOnlyDefault
        return max(iconWidth, theme.button.sizeMinWidthDefault, theme.sizes.minInteractiveAreaDefault)
    }

    private var reservesSpaceForControls: Bool {
        let requestedLeadingInset = showsPreviousButton ? buttonWidth : gridMargin
        let requestedTrailingInset = showsNextButton ? buttonWidth : gridMargin
        // Keep at least one usable tab visible in narrow containers. The row still
        // scrolls using a gesture, keyboard or remote when the buttons do not fit.
        guard tags.count > 1, let preferredWidth else { return false }
        return preferredWidth + 2 * gridMargin > width
            && width - requestedLeadingInset - requestedTrailingInset >= theme.sizes.minInteractiveAreaDefault
    }

    // MARK: Helpers

    private func scrollRow(targets: TabScrollTargets<Tag>) -> some View {
        ScrollViewReader { proxy in
            ScrollView(.horizontal, showsIndicators: false) {
                content(viewportWidth, showsPrevious || showsNext ? coordinateSpace : nil)
            }
            .coordinateSpace(name: coordinateSpace)
            .transformAnchorPreference(key: TabsDividerBounds.self, value: .bounds) { $0[.viewport] = $1 }
            .overlay(alignment: .leading) {
                if showsPrevious, targets.previous != nil { fade(atStart: true) }
            }
            .overlay(alignment: .trailing) {
                if showsNext, targets.next != nil { fade(atStart: false) }
            }
            .padding(.leading, leadingInset)
            .padding(.trailing, trailingInset)
            .overlay(alignment: .leading) {
                if showsPrevious { scrollButton(previous: true, target: targets.previous, proxy: proxy) }
            }
            .overlay(alignment: .trailing) {
                if showsNext { scrollButton(previous: false, target: targets.next, proxy: proxy) }
            }
            .onPreferenceChange(TabScrollFrames<Tag>.self) { frames = $0 }
            .onAppear {
                if selection != tags.first { proxy.scrollTo(selection) }
            }
            .onChange(of: selection) { proxy.scrollTo($0) }
            .onChange(of: tags) { _ in proxy.scrollTo(selection) }
        }
    }

    private func scrollButton(previous: Bool, target: Tag?, proxy: ScrollViewProxy) -> some View {
        let asset = previous ? "Component-list-item-previous" : "Component-list-item-next"
        let label = previous ? "core_tabs_previous_a11y".localized() : "core_tabs_next_a11y".localized()
        return OUDSButton(image: OUDSImage(asset: Image(decorative: asset, bundle: theme.resourcesBundle),
                                           flipped: layoutDirection == .rightToLeft,
                                           accessibilityLabel: label),
                          appearance: .minimal)
        {
            if let target { proxy.scrollTo(target) }
        }
        .disabled(target == nil)
        .frame(width: buttonWidth)
    }

    private func fade(atStart: Bool) -> some View {
        let background = hasStickyBackground ? theme.colors.overlaySticky : theme.colors.bgPrimary
        let color = background.color(for: colorScheme)
        return LinearGradient(colors: [color, color.opacity(0)],
                              startPoint: atStart ? .leading : .trailing,
                              endPoint: atStart ? .trailing : .leading)
            .frame(width: theme.button.sizeIconOnlyDefault)
            .allowsHitTesting(false)
            .accessibilityHidden(true)
    }
}

// MARK: - Tab Scroll Targets

/// The closest tab hidden or partially hidden beyond either edge, in reading order.
struct TabScrollTargets<Tag: Hashable> {
    let previous: Tag?
    let next: Tag?

    init(tags: [Tag], frames: [Tag: CGRect], width: CGFloat, layoutDirection: LayoutDirection) {
        let tolerance: CGFloat = 0.5
        let rtl = layoutDirection == .rightToLeft
        previous = tags.last { tag in
            guard let frame = frames[tag] else { return false }
            return rtl ? frame.maxX > width + tolerance : frame.minX < -tolerance
        }
        next = tags.first { tag in
            guard let frame = frames[tag] else { return false }
            return rtl ? frame.minX < -tolerance : frame.maxX > width + tolerance
        }
    }
}

// MARK: - Tab Scroll Frames

struct TabScrollFrames<Tag: Hashable>: PreferenceKey {
    static var defaultValue: [Tag: CGRect] { [:] }

    static func reduce(value: inout [Tag: CGRect], nextValue: () -> [Tag: CGRect]) {
        value.merge(nextValue(), uniquingKeysWith: { _, latest in latest })
    }
}
#endif
