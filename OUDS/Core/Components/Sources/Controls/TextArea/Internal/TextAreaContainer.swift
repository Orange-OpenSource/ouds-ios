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
    let minLinesNumber: Int
    let constrainedMaxHeight: Bool
    let accessibilityHint: String?
    let bottomAction: AnyView?
    let showExtraTrailingSpace: Bool

    @State private var hover: Bool = false
    @FocusState private var focused: Bool
    @Environment(\.theme) private var theme

    // MARK: - Body

    // swiftlint:disable accessibility_trait_for_button
    // Not a button; a11y trait for text editor defined elsewhere
    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top, spacing: theme.textInput.spaceColumnGapDefault) {
                // Main content: label + text editor
                VStack(alignment: .leading, spacing: theme.textInput.spaceRowGapLabelInput) {
                    // Label is always at the top in small typography — same pattern as OUDSTextInput.
                    TextAreaLabelContainer(label: label,
                                           isSmallLabel: isSmallLabel,
                                           status: status,
                                           interactionState: interactionState,
                                           isOverLimit: isOverLimit)

                    TextAreaInputText(placeholder: placeholder ?? "",
                                      text: text,
                                      status: status,
                                      minLinesNumber: minLinesNumber,
                                      constrainedMaxHeight: constrainedMaxHeight)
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

                // Trailing indicator: error icon or loading spinner.
                // The top of the container is aligned with the top of the main content
                TextAreaTrailingContainer(status: status,
                                          interactionState: interactionState,
                                          isOverLimit: isOverLimit,
                                          isSmallLabel: isSmallLabel,
                                          showExtraTrailingSpace: showExtraTrailingSpace)
            }
            .padding(.top, paddingTop)
            .padding(.bottom, paddingBottom)
            .padding(.leading, theme.textInput.spacePaddingInlineDefault)
            .padding(.trailing, theme.textInput.spacePaddingInlineLeadingTrailingAction)

            if let bottomAction {
                bottomAction
            }
        }
        .modifier(TextAreaBackgroundModifier(status: status,
                                             interactionState: interactionState,
                                             isOverLimit: isOverLimit,
                                             isOutlined: isOutlined))
        .modifier(TextAreaBorderModifier(status: status,
                                         interactionState: interactionState,
                                         isOverLimit: isOverLimit,
                                         isOutlined: isOutlined))
        #if !os(watchOS) && !os(tvOS)
        .onHover { hover = $0 }
        #endif
        // swiftlint:enable accessibility_trait_for_button
    }

    // MARK: - Helpers

    private var paddingTop: CGFloat {
        isSmallLabel ? theme.textArea.spacePaddingBlock : theme.textArea.spacePaddingBlockTopEmpty
    }

    private var paddingBottom: CGFloat {
        if bottomAction == nil {
            isSmallLabel ? theme.textArea.spacePaddingBlock : theme.spaces.fixedNone
        } else {
            theme.spaces.fixedNone
        }
    }

    private var interactionState: TextAreaInteractionState {
        TextAreaInteractionState(focused: focused, hover: hover)
    }

    private var isSmallLabel: Bool {
        !text.wrappedValue.isEmpty || placeholder?.isEmpty == false || interactionState == .focused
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
