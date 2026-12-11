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

/// An ``OUDSActionCard`` is a container component used to group related content (text, images, actions, etc.)
/// inside a styled surface with a background, optional borders and optional elevation. It also handles interaction
/// to make some action when clicked.
///
/// The card does not impose any particular content layout: any content can be provided through a `@ViewBuilder`,
/// and the card applies the background, borders, corner radius and skeleton loading behavior according to the given ``OUDSCardStyle`` and interaction state.
///
/// ## Handle action on card
///
/// An action can be provided to make some stuff when card is clicked.
/// Introduced by this interaction, the `@ViewBuilder` propose to the ``OUDSButtonInteractionState`` to adjust card
/// content according to its value.
///
/// ## Code samples
///
/// ```swift
///    // Build a basic action card with content and action in filled style
///    OUDSActionCard(style: .filled()) {
///        // Do some action here
///    } content: { interactionState in
///        CardContent()
///    }
///
///    // Disable the interaction
///    OUDSActionCard(style: .filled()) {
///        // Do some action here
///    } content: { interactionState in
///         CardContent()
///    }
///    .disabled(true)
///
///    // Set the card as skeleon
///    OUDSActionCard(style: .filled()) {
///        // Do some action here
///    } content: { interactionState in
///         CardContent()
///    }
///    .showSkeleton(isVisible: true)
///
///
///    // Set the card in loading state with progress
///    OUDSActionCard(style: .filled(), loader: .init(progress: 0.75)) {
///        // Do some action here
///    } content: { interactionState in
///         CardContent()
///    }
/// ```
///
/// ## Special states
///
/// The card automatically reacts to the `View/disabled(_:)` method to adjust its background
/// and borders rendering (e.g. for a disabled interaction state), and supports skeleton loading
/// through the `View/showSkeleton(isVisible:isAnimated:)` modifier applied around its clipped shape.
/// Providing a loader disables the card's action until the loader is removed.
///
/// ## Accessibility considerations
///
/// Always check the results of rich text mode with high contrast, light and dark modes, and Voice Over vocalization.
/// If the `View` with the ``OUDSActionCard`` has actions (at least one, otherwise use ``OUDSCard`` instead), you will have to
/// use [the accessibility actions from Voice Over](https://developer.apple.com/documentation/swiftui/view/accessibilityactions(_:)).
/// In addition, you should priorize [the order of the focus Voice Over must follow](https://developer.apple.com/documentation/swiftui/view/accessibilitysortpriority(_:)).
/// While the loader is visible, VoiceOver reads the localized loading state and the percentage if progress is available.
///
/// ## Design documentation
///
/// [unified-design-system.orange.com](https://r.orange.fr/r/S-ouds-doc-card)
///
/// ## Themes rendering
///
/// ### Orange
///
/// ![A custom view inside a card in light and dark mode with Orange theme](component_card_Orange)
///
/// ### Orange Compact
///
/// ![A custom view inside a card in light and dark mode with Orange Compact theme](component_card_OrangeCompact)
///
/// ### Sosh
///
/// ![A custom view inside a card in light and dark mode with Sosh theme](component_card_Sosh)
///
/// ### Wireframe
///
/// ![A custom view inside a card in light and dark mode with Wireframe theme](component_card_Wireframe)
///
/// - Version: 1.0.0 (Figma component design version)
/// - Since: 4.0.0
@available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
public struct OUDSActionCard<Content: View>: View {

    // MARK: Properties

    private let style: OUDSCardStyle
    private let loader: OUDSActionCardLoader?
    private let content: (_ interactionState: OUDSButtonInteractionState) -> Content
    private let action: () -> Void

    @Environment(\.skeletonState) private var skeletonState

    // MARK: Initializer

    /// Creates a card with the given style and content.
    ///
    /// Use the `View/disabled(_:)` method to disable the card independently of loading.
    ///
    /// - Parameters:
    ///    - style: The ``OUDSCardStyle`` applied to the card, defining its background, borders and elevation.
    ///    - loader: The loading indicator to display while the card's action is disabled. Defaults to `nil`.
    ///    - action: The action called when card is clicked.
    ///    - content: A view builder that produces the content to display inside the card. The ``OUDSButtonInteractionState``
    ///    can be used by builder to adjust its content according to state value.
    public init(style: OUDSCardStyle,
                loader: OUDSActionCardLoader? = nil,
                action: @escaping () -> Void,
                @ViewBuilder content: @escaping (_ interactionState: OUDSButtonInteractionState) -> Content)
    {
        self.style = style
        self.loader = loader
        self.action = action
        self.content = content
    }

    // MARK: Body

    public var body: some View {
        let button = OUDSInteractionButton(action: action) { interactionState in
            let styledContent = content(interactionState)
                .modifier(CardStyleModifier(style: style,
                                            loader: loader,
                                            interactionState: interactionState))

            if case .outlined = style {
                // The outlined style has no fill, but its transparent area must still respond to presses.
                styledContent.contentShape(Rectangle())
            } else {
                styledContent
            }
        }
        .disabled(loader != nil)
        .componentDebugOverlay()

        let loadingLabel = skeletonState == nil ? loader?.loadingAccessibilityLabel : nil
        if #available(iOS 18, macOS 15, visionOS 2, tvOS 18, *) {
            button.accessibilityLabel(Text(verbatim: loadingLabel ?? ""), isEnabled: loadingLabel != nil)
        } else if let loadingLabel {
            button.accessibilityLabel(Text(verbatim: loadingLabel))
        } else {
            button
        }
    }
}
