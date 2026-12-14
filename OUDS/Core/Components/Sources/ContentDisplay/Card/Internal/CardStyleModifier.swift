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

import OUDSThemesContract
import OUDSTokensSemantic
import SwiftUI

/// Applies background and border according to ``OUDSCardStyle``and ``OUDSButtonInteractionState``
struct CardStyleModifier: ViewModifier {

    // MARK: Properties

    let style: OUDSCardStyle
    let loader: OUDSActionCardLoader?
    let interactionState: OUDSButtonInteractionState

    @Environment(\.theme) private var theme

    // MARK: Body

    func body(content: Content) -> some View {
        ZStack {
            if let loader {
                loader
                    .accessibilityHidden(true) // The action card provides the loading label.
                content.hidden()
            } else {
                content
            }
        }
        .modifier(CardBackgroundModifier(style: style,
                                         isLoading: loader != nil,
                                         interactionState: interactionState))
        .clipShape(RoundedRectangle(cornerRadius: borderRadius))
        .modifier(CardBordersModifier(style: style,
                                      isLoading: loader != nil,
                                      interactionState: interactionState))
        .skeleton(shape: RoundedRectangle(cornerRadius: borderRadius))
    }

    // MARK: Helpers

    private var borderRadius: BorderRadiusSemanticToken {
        theme.tuning.hasRoundedCardItems ? theme.card.borderRadiusRounded : theme.card.borderRadiusDefault
    }
}
