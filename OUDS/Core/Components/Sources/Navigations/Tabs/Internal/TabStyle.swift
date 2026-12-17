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

// MARK: - Tab Style

struct TabStyle: ViewModifier {

    let appearance: TabsAppearance
    let selected: Bool
    let interaction: OUDSButtonInteractionState
    let isFocused: Bool
    let usesMinimumWidth: Bool

    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var colorScheme

    // MARK: Body

    func body(content: Content) -> some View {
        content
            // A negative gap lets the indicator overlap the content's padding.
            .padding(indicatorOnTop ? .top : .bottom, indicatorHeight + indicatorGap)
            .overlay(alignment: indicatorOnTop ? .top : .bottom) { currentIndicator }
            .frame(minWidth: usesMinimumWidth ? theme.sizes.minInteractiveAreaDefault : nil,
                   minHeight: theme.sizes.minInteractiveAreaDefault)
            .foregroundColor(contentColor(in: theme))
            .background(backgroundColor)
            .overlay { tabBorder }
            .clipShape(shape)
            .overlay { focusRing }
    }

    // MARK: Computed properties

    private var indicatorOnTop: Bool {
        appearance == .contained
    }

    private var currentIndicator: some View {
        TabShape(topRadius: indicatorTopRadius, bottomRadius: indicatorBottomRadius)
            .fill(indicatorColor)
            .frame(height: indicatorHeight)
            .opacity(indicatorOpacity)
    }

    @ViewBuilder
    private var tabBorder: some View {
        if appearance == .contained {
            let color = borderColor

            if topWidth == sideWidth, bottomWidth == sideWidth {
                if sideWidth > 0 {
                    shape.stroke(color.color(for: colorScheme), lineWidth: 2 * sideWidth)
                }
            } else if topWidth == sideWidth, sideWidth > 0, bottomWidth == 0, shape.bottomRadius == 0 {
                TabShape(topRadius: shape.topRadius, bottomRadius: 0, drawsBottomEdge: false)
                    .stroke(color.color(for: colorScheme),
                            style: StrokeStyle(lineWidth: 2 * sideWidth, lineCap: .butt))
            } else {
                Rectangle().fill(color).frame(height: topWidth).frame(maxHeight: .infinity, alignment: .top)
                Rectangle().fill(color).frame(height: bottomWidth).frame(maxHeight: .infinity, alignment: .bottom)
                Rectangle().fill(color).frame(width: sideWidth).frame(maxWidth: .infinity, alignment: .leading)
                Rectangle().fill(color).frame(width: sideWidth).frame(maxWidth: .infinity, alignment: .trailing)
            }
        }
    }

    @ViewBuilder
    private var focusRing: some View {
        if isFocused, interaction != .disabled {
            shape
                .stroke(theme.colors.borderFocus.color(for: colorScheme), lineWidth: theme.borders.widthFocus)
                .padding(theme.borders.widthFocus / 2)
        }
    }

    func contentColor(in theme: OUDSTheme, forDescription: Bool = false) -> MultipleColorSemanticToken {
        if appearance == .contained {
            let tokens = theme.containedTabs
            return selected
                ? resolve(
                    enabled: forDescription ? tokens.colorContentSelectedEnabledDescription : tokens.colorContentSelectedEnabled,
                    hover: tokens.colorContentSelectedHover,
                    pressed: tokens.colorContentSelectedPressed,
                    disabled: tokens.colorContentSelectedDisabled,
                    focus: tokens.colorContentSelectedFocus)
                : resolve(
                    enabled: forDescription ? tokens.colorContentUnselectedEnabledDescription : tokens.colorContentUnselectedEnabled,
                    hover: tokens.colorContentUnselectedHover,
                    pressed: tokens.colorContentUnselectedPressed,
                    disabled: tokens.colorContentUnselectedDisabled,
                    focus: tokens.colorContentUnselectedFocus)
        }
        let tokens = theme.lineTabs
        return selected
            ? resolve(
                enabled: forDescription ? tokens.colorContentSelectedEnabledDescription : tokens.colorContentSelectedEnabled,
                hover: tokens.colorContentSelectedHover,
                pressed: tokens.colorContentSelectedPressed,
                disabled: theme.colors.actionDisabled,
                focus: tokens.colorContentSelectedFocus)
            : resolve(
                enabled: forDescription ? tokens.colorContentUnselectedEnabledDescription : tokens.colorContentUnselectedEnabled,
                hover: tokens.colorContentUnselectedHover,
                pressed: tokens.colorContentUnselectedPressed,
                disabled: theme.colors.actionDisabled,
                focus: tokens.colorContentUnselectedFocus)
    }

    private var backgroundColor: MultipleColorSemanticToken {
        if appearance == .contained {
            let tokens = theme.containedTabs
            return selected
                ? resolve(
                    enabled: tokens.colorBgSelectedEnabled,
                    hover: tokens.colorBgSelectedHover,
                    pressed: tokens.colorBgSelectedPressed,
                    disabled: tokens.colorBgSelectedDisabled,
                    focus: tokens.colorBgSelectedFocus)
                : resolve(
                    enabled: tokens.colorBgUnselectedEnabled,
                    hover: tokens.colorBgUnselectedHover,
                    pressed: tokens.colorBgUnselectedPressed,
                    disabled: tokens.colorBgUnselectedDisabled,
                    focus: tokens.colorBgUnselectedFocus)
        }
        let tokens = theme.lineTabs
        return selected
            ? resolve(
                enabled: tokens.colorBgSelectedEnabled,
                hover: tokens.colorBgSelectedHover,
                pressed: tokens.colorBgSelectedPressed,
                disabled: tokens.colorBgSelectedDisabled,
                focus: tokens.colorBgSelectedFocus)
            : resolve(
                enabled: theme.colors.opacityTransparent,
                hover: tokens.colorBgUnselectedHover,
                pressed: tokens.colorBgUnselectedPressed,
                disabled: theme.colors.opacityTransparent,
                focus: tokens.colorBgUnselectedFocus)
    }

    private var borderColor: MultipleColorSemanticToken {
        let tokens = theme.containedTabs
        return selected
            ? resolve(
                enabled: tokens.colorBorderSelectedEnabled,
                hover: tokens.colorBorderSelectedHover,
                pressed: tokens.colorBorderSelectedPressed,
                disabled: tokens.colorBorderSelectedDisabled,
                focus: tokens.colorBorderSelectedFocus)
            : resolve(
                enabled: tokens.colorBorderUnselectedEnabled,
                hover: tokens.colorBorderUnselectedHover,
                pressed: tokens.colorBorderUnselectedPressed,
                disabled: tokens.colorBorderUnselectedDisabled,
                focus: tokens.colorBorderUnselectedFocus)
    }

    private var indicatorColor: MultipleColorSemanticToken {
        guard selected else { return theme.colors.opacityTransparent }
        if interaction == .disabled { return theme.colors.actionDisabled }
        return theme.colors.actionSelected
    }

    private var indicatorOpacity: Double {
        if appearance == .contained {
            return selected ? theme.containedTabs.opacityCurrentIndicatorSelected : theme.containedTabs.opacityCurrentIndicatorUnselected
        }
        return selected ? 1 : theme.lineTabs.opacityCurrentIndicatorUnselected
    }

    private var indicatorHeight: CGFloat {
        appearance == .line ? theme.lineTabs.sizeHeightCurrentIndicator : theme.containedTabs.sizeHeightCurrentIndicator
    }

    private var indicatorGap: CGFloat {
        appearance == .line ? theme.lineTabs.spaceRowGapCurrentIndicator : theme.containedTabs.spaceRowGapCurrentIndicator
    }

    private var shape: TabShape {
        switch appearance {
        case .line:
            TabShape(topRadius: theme.lineTabs.borderRadiusTopTab, bottomRadius: theme.lineTabs.borderRadiusBottomTab)
        case .contained:
            TabShape(topRadius: theme.containedTabs.borderRadiusTopTab, bottomRadius: theme.containedTabs.borderRadiusBottomTab)
        }
    }

    private var indicatorTopRadius: CGFloat {
        appearance == .line ? theme.lineTabs.borderRadiusTopCurrentIndicator : theme.borders.radiusNone
    }

    private var indicatorBottomRadius: CGFloat {
        appearance == .line ? theme.lineTabs.borderRadiusBottomCurrentIndicator : theme.borders.radiusNone
    }

    private var topWidth: CGFloat {
        if selected { return theme.containedTabs.borderWidthSelectedTopTab }
        return isInteracting ? theme.containedTabs.borderWidthUnselectedTopTabInteraction : theme.containedTabs.borderWidthUnselectedTopTab
    }

    private var bottomWidth: CGFloat {
        if selected { return theme.containedTabs.borderWidthSelectedBottomTab }
        return isInteracting ? theme.containedTabs.borderWidthUnselectedBottomTabInteraction : theme.containedTabs.borderWidthUnselectedBottomTab
    }

    private var sideWidth: CGFloat {
        if selected { return theme.containedTabs.borderWidthSelectedStartEndTab }
        return isInteracting ? theme.containedTabs.borderWidthUnselectedStartEndInteraction : theme.containedTabs.borderWidthUnselectedStartEndTab
    }

    private var isInteracting: Bool {
        interaction != .disabled && (isFocused || interaction == .hover || interaction == .pressed)
    }

    // MARK: Helpers

    private func resolve(
        enabled: MultipleColorSemanticToken,
        hover: MultipleColorSemanticToken,
        pressed: MultipleColorSemanticToken,
        disabled: MultipleColorSemanticToken,
        focus: MultipleColorSemanticToken) -> MultipleColorSemanticToken
    {
        if interaction == .disabled { return disabled }
        if interaction == .pressed { return pressed }
        if isFocused { return focus }
        return interaction == .hover ? hover : enabled
    }
}

// MARK: - Tag Shape

private struct TabShape: Shape {
    let topRadius: CGFloat
    let bottomRadius: CGFloat
    let drawsBottomEdge: Bool

    init(topRadius: CGFloat, bottomRadius: CGFloat, drawsBottomEdge: Bool = true) {
        self.topRadius = topRadius
        self.bottomRadius = bottomRadius
        self.drawsBottomEdge = drawsBottomEdge
    }

    func path(in rect: CGRect) -> Path {
        let maximum = min(rect.width, rect.height) / 2
        let top = max(0, min(topRadius, maximum))
        let bottom = max(0, min(bottomRadius, maximum))

        var path = Path()
        path.move(to: CGPoint(x: rect.minX + top, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX - top, y: rect.minY))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX, y: rect.minY + top),
            control: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - bottom))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX - bottom, y: rect.maxY),
            control: CGPoint(x: rect.maxX, y: rect.maxY))

        let bottomLeft = CGPoint(x: rect.minX + bottom, y: rect.maxY)
        if drawsBottomEdge {
            path.addLine(to: bottomLeft)
        } else {
            path.move(to: bottomLeft)
        }

        path.addQuadCurve(
            to: CGPoint(x: rect.minX, y: rect.maxY - bottom),
            control: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + top))
        path.addQuadCurve(
            to: CGPoint(x: rect.minX + top, y: rect.minY),
            control: CGPoint(x: rect.minX, y: rect.minY))

        if drawsBottomEdge {
            path.closeSubpath()
        }

        return path
    }
}

#endif
