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

import SwiftUI

/// An ``OUDSCard`` is a container component used to group related content (text, images, buttons,  etc.)
/// inside a styled surface with a background, optional borders and optional elevation.
///
/// The card does not impose any particular content layout: any content can be provided through a `@ViewBuilder`,
/// and the card applies the background, borders, corner radius and skeleton loading behavior according to the given ``OUDSCardStyle``.
///
/// ## Code samples
///
/// ```swift
/// // An outlined card
/// OUDSCard(style: .outlined) {
///     CardContent()
/// }
/// ```
///
/// ## Background support
///
/// For elevated style, the card needs to know the color of surface where it is placed to adjust its background to apply elevation effect.
///
/// To do so, the card can be wrapped in the ``OUDSColoredSurface`` with the desired color within the supported ones. The other colors has same behavior as the `onBgPrimary`.
///
/// ```swift
/// OUDSColoresdSurface(.bgPrimary) {
///    OUDSCard(style: .elevated()) {
///       CardContent()
///    }
/// }
/// ```
///
/// Otherwise a color can be applyed to the background of the parent view and the same color is provided to the elevated
/// style as parameter.
///
/// ```
/// VStack {
///    OUDSCard(style: .elevated(onBackground: .primary)) {
///       CardContent()
///    }
/// }
/// .background(theme.colors.bgPrimary)
/// ```
///
/// ## Special states
///
/// The card automatically reacts to the `View/disabled(_:)` method to adjust its background
/// and borders rendering (e.g. for a disabled interaction state), and supports skeleton loading
/// through the `View/showSkeleton(isVisible:isAnimated:)` modifier applied around its clipped shape.
///
/// ## Accessibility considerations
///
/// Always check the results of rich text mode with high contrast, light and dark modes, and Voice Over vocalization.
/// If the `View` has actions, you will have to
/// use [the accessibility actions from Voice Over](https://developer.apple.com/documentation/swiftui/view/accessibilityactions(_:)).
/// In addition, you should priorize [the order of the focus Voice Over must follow](https://developer.apple.com/documentation/swiftui/view/accessibilitysortpriority(_:)).
///
/// ## Design documentation
///
/// [unified-design-system.orange.com](https://r.orange.fr/r/S-ouds-doc-card)
///
/// ## Themes rendering
///
/// ### Orange
///
/// ![A custom view in card component with Orange theme](component_card_Orange)
///
/// ### Orange Compact
///
/// ![A custom view in card component with Orange Compact theme](component_card_OrangeCompact)
///
/// ### Sosh
///
/// ![A custom view in card component  with Sosh theme](component_card_Sosh)
///
/// ### Wireframe
///
/// ![A custom view in card component with Wireframe theme](component_card_Wireframe)
///
/// - Version: 1.0.0 (Figma component design version)
/// - Since: 4.0.0
@available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
public struct OUDSCard<Content: View>: View {

    // MARK: Properties

    private let style: OUDSCardStyle
    private let content: Content

    @Environment(\.isEnabled) private var isEnabled

    // MARK: Initializer

    /// Creates a card with the given style and content.
    ///
    /// Use the `View/disabled(_:)` method to have component in disabled state.
    ///
    /// - Parameters:
    ///    - style: The ``OUDSCardStyle`` applied to the card, defining its background, borders and elevation.
    ///    - content: A view builder that produces the content to display inside the card.
    public init(style: OUDSCardStyle,
                @ViewBuilder content: @escaping () -> Content)
    {
        self.content = content()
        self.style = style
    }

    // MARK: Body

    public var body: some View {
        content.modifier(CardStyleModifier(style: style, loader: nil, interactionState: interactionState))
            .componentDebugOverlay()
    }

    // MARK: Helpers

    private var interactionState: OUDSButtonInteractionState {
        isEnabled ? .enabled : .disabled
    }
}
