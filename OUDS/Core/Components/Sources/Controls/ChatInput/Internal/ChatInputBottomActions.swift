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

#if !os(watchOS) && !os(tvOS)
import OUDSThemesContract
import SwiftUI

struct ChatInputBottomActions: View {

    // MARK: Properties

    let sendAction: () -> Void
    let iconButtons: [OUDSChatInput.BottomIconButton]
    let slot: AnyView?
    let status: OUDSTextArea.Status

    @Environment(\.theme) private var theme

    // MARK: Body

    var body: some View {
        HStack(spacing: 0) {
            ForEach(iconButtons, id: \.id) { button in
                button
            }

            if let slot {
                Spacer()

                slot
            }

            Spacer()

            OUDSButton(image: OUDSImage(name: "functional-actions-send", accessibilityLabel: "core_chatInput_send_a11y".localized()),
                       appearance: .minimal,
                       size: .small,
                       action: sendAction)
        }
        .disabled(disabledButton)
        .padding(.horizontal, theme.textInput.spacePaddingInlineLeadingTrailingAction)
        .padding(.bottom, theme.textInput.spacePaddingBlockDefault)
    }

    private var disabledButton: Bool {
        switch status {
        case .readOnly, .disabled:
            true
        default:
            false
        }
    }
}
#endif
