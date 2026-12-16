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
import OUDSFoundations
import OUDSThemesContract
import OUDSTokensRaw
import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

struct TextAreaContainer: View {

    // MARK: - Properties

    let label: String
    let text: Binding<String>
    let placeholder: String?
    let isOverLimit: Bool
    let excessCount: Int
    let status: OUDSTextArea.Status
    let isOutlined: Bool
    let initialNumberOfLines: Int
    let numberOfLinesBeforeScroll: Int
    let accessibilityHint: String?
    let bottomContent: AnyView?
    let showExtraTrailingSpace: Bool

    @State private var hover: Bool = false
    @FocusState private var focused: Bool
    @Environment(\.theme) private var theme

    // MARK: - Body

    // swiftlint:disable accessibility_trait_for_button
    // Not a button; a11y trait for text editor defined elsewhere
    var body: some View {
        let trailing = TextAreaTrailingContainer(status: status,
                                                 interactionState: interactionState,
                                                 isOverLimit: isOverLimit,
                                                 isSmallLabel: isSmallLabel,
                                                 showExtraTrailingSpace: showExtraTrailingSpace,
                                                 isChatInput: isChatInput)
        VStack(spacing: 0) {
            HStack(alignment: isChatInput ? .center : .top, spacing: theme.textInput.spaceColumnGapDefault) {
                // Main content: label + text editor
                VStack(alignment: .leading, spacing: isChatInput ? 0 : theme.textInput.spaceRowGapLabelInput) {
                    // Label is always at the top in small typography — same pattern as OUDSTextInput.
                    TextAreaLabelContainer(label: label,
                                           isSmallLabel: isSmallLabel,
                                           status: status,
                                           interactionState: interactionState,
                                           isOverLimit: isOverLimit)

                    TextAreaInputText(placeholder: placeholder ?? "",
                                      text: text,
                                      status: status,
                                      initialNumberOfLines: initialNumberOfLines,
                                      numberOfLinesBeforeScroll: numberOfLinesBeforeScroll)
                        .focused($focused)
                        .allowsHitTesting(status != .readOnly && status != .disabled)
                        .onTapGesture {
                            guard status != .readOnly, status != .disabled else { return }
                            focused = true
                        }
                }
                .accessibilityLabel(accessibilityLabel)
                .accessibilityValue(accessibilityValue)
                .accessibilityHint(accessibilityHint ?? "")

                trailing
            }
            .padding(.top, paddingTop)
            .padding(.bottom, paddingBottom)
            .padding(.leading, theme.textInput.spacePaddingInlineDefault)
            .padding(.trailing, isChatInput && !trailing.hasIndicator
                ? theme.textInput.spacePaddingInlineDefault
                : theme.textInput.spacePaddingInlineLeadingTrailingAction)

            if let bottomContent {
                bottomContent
            }
        }
        .modifier(TextAreaBackgroundModifier(status: status,
                                             interactionState: interactionState,
                                             isOverLimit: isOverLimit,
                                             isOutlined: isOutlined))
        .modifier(TextAreaBorderModifier(status: status,
                                         interactionState: interactionState,
                                         isOverLimit: isOverLimit,
                                         isOutlined: isOutlined,
                                         isChatInput: isChatInput))
        #if !os(watchOS) && !os(tvOS)
            .onHover { hover = $0 }
        #endif
        // swiftlint:enable accessibility_trait_for_button
    }

    // MARK: - Helpers

    private var isChatInput: Bool {
        bottomContent != nil
    }

    private var paddingTop: CGFloat {
        isChatInput || isSmallLabel ? theme.textArea.spacePaddingBlock : theme.textArea.spacePaddingBlockTopEmpty
    }

    private var paddingBottom: CGFloat {
        isChatInput || isSmallLabel ? theme.textArea.spacePaddingBlock : theme.spaces.fixedNone
    }

    private var interactionState: TextAreaInteractionState {
        TextAreaInteractionState(focused: focused, hover: hover)
    }

    private var isSmallLabel: Bool {
        isChatInput || !text.wrappedValue.isEmpty || placeholder?.isEmpty == false || interactionState == .focused
    }

    private var accessibilityLabel: String {
        label.isEmpty ? placeholder ?? "" : label
    }

    private var accessibilityValue: String {
        let emptyDescription = "core_textInput_empty_a11y".localized()
        let valueDescription = text.wrappedValue.isEmpty ? emptyDescription : text.wrappedValue

        let stateDescription = if isOverLimit {
            String(format: "core_textArea_charactersTooMany".localized(), excessCount)
        } else {
            switch status {
            case .disabled, .readOnly:
                "core_common_disabled_a11y".localized()
            case let .error(message):
                "core_common_onError_a11y".localized() + ": \(message.rawValue)"
            case .loading:
                "core_common_loading_a11y".localized()
            case .enabled:
                ""
            }
        }

        return "\(valueDescription). \(stateDescription)"
    }
}
#endif
