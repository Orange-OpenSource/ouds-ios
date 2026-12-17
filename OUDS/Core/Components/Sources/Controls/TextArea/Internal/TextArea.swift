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
import OUDSTokensComponent
import OUDSTokensSemantic
import SwiftUI

/// Internal text area used by ``OUDSTextArea`` and ``OUDSChatInput``.
struct TextArea: View {

    // MARK: - Properties

    let label: String
    let text: Binding<String>
    let placeholder: String?
    let helperText: OUDSTextArea.HelperText?
    let helperLink: OUDSTextArea.Helperlink?
    let helperLinkDensity: OUDSLink.Density
    let status: OUDSTextArea.Status
    let isOutlined: Bool
    let constrainedMaxWidth: Bool
    let initialNumberOfLines: Int
    let numberOfLinesBeforeScroll: Int
    let showExtraTrailingSpace: Bool
    let bottomContent: AnyView?

    @Environment(\.theme) private var theme

    // MARK: - Initializers

    // swiftlint:disable function_default_parameter_at_end
    /// Creates a text area.
    init(label: String,
         text: Binding<String>,
         placeholder: String? = nil,
         helperText: OUDSTextArea.HelperText? = nil,
         helperLink: OUDSTextArea.Helperlink? = nil,
         helperLinkDensity: OUDSLink.Density = .default,
         isOutlined: Bool = false,
         constrainedMaxWidth: Bool = false,
         initialNumberOfLines: Int,
         numberOfLinesBeforeScroll: Int,
         showExtraTrailingSpace: Bool,
         status: OUDSTextArea.Status = .enabled,
         bottomContent: AnyView? = nil)
    {
        self.label = label
        self.text = text
        self.placeholder = placeholder
        self.helperText = helperText
        self.helperLink = helperLink
        self.helperLinkDensity = helperLinkDensity
        self.isOutlined = isOutlined
        self.status = status
        self.constrainedMaxWidth = constrainedMaxWidth
        self.initialNumberOfLines = initialNumberOfLines
        self.numberOfLinesBeforeScroll = numberOfLinesBeforeScroll
        self.bottomContent = bottomContent
        self.showExtraTrailingSpace = showExtraTrailingSpace
    }

    // swiftlint:enable function_default_parameter_at_end

    // MARK: - Over-limit helpers

    /// `true` when `helperText` is `.charactersMaxCount` and the current text exceeds the limit.
    private var isOverLimit: Bool {
        Self.textDoesExceedLimit(text.wrappedValue, helperText: helperText)
    }

    @inlinable static func textDoesExceedLimit(_ text: String, helperText: OUDSTextArea.HelperText?) -> Bool {
        guard case let .charactersMaxCount(limit) = helperText else { return false }
        return text.count > Int(limit)
    }

    /// The number of characters beyond the limit, or 0 when within bounds.
    private var excessCount: Int {
        Self.textExceedingCount(text.wrappedValue, helperText: helperText)
    }

    @inlinable static func textExceedingCount(_ text: String, helperText: OUDSTextArea.HelperText?) -> Int {
        guard case let .charactersMaxCount(limit) = helperText else { return 0 }
        return max(0, text.count - Int(limit))
    }

    /// How many characters the user can still type before hitting the limit.
    /// Returns 0 when at or beyond the limit.
    private var remainingCount: Int {
        Self.textRemainingCount(text.wrappedValue, helperText: helperText)
    }

    @inlinable static func textRemainingCount(_ text: String, helperText: OUDSTextArea.HelperText?) -> Int {
        guard case let .charactersMaxCount(maxLength) = helperText else { return 0 }
        return max(0, Int(maxLength) - text.count)
    }

    // MARK: Body

    var body: some View {
        VStack(alignment: .leading, spacing: theme.spaces.fixedNone) {
            VStack(alignment: .leading, spacing: theme.spaces.fixedNone) {
                TextAreaContainer(label: label,
                                  text: text,
                                  placeholder: placeholder,
                                  isOverLimit: isOverLimit,
                                  excessCount: excessCount,
                                  status: status,
                                  isOutlined: isOutlined,
                                  initialNumberOfLines: initialNumberOfLines,
                                  numberOfLinesBeforeScroll: numberOfLinesBeforeScroll,
                                  accessibilityHint: helperText?.accessibilityDescription(remainingCount: remainingCount),
                                  bottomContent: bottomContent,
                                  showExtraTrailingSpace: showExtraTrailingSpace)

                TextAreaHelperErrorTextContainer(helperText: helperText,
                                                 status: status,
                                                 isOverLimit: isOverLimit,
                                                 excessCount: excessCount,
                                                 remainingCount: remainingCount)
                    .accessibilityHidden(true)
            }
            .accessibilityElement(children: .contain)

            if let helperLink, !helperLink.text.isEmpty {
                OUDSLink(text: helperLink.text,
                         size: .small,
                         density: helperLinkDensity,
                         action: helperLink.action)
                    .padding(.horizontal, theme.textInput.spacePaddingInlineDefault)
            }
        }
        .frame(minWidth: theme.textInput.sizeMinWidth,
               maxWidth: constrainedMaxWidth ? theme.textArea.sizeMaxWidth : .infinity,
               minHeight: theme.textArea.sizeMinHeightInput,
               alignment: .leading)
        .skeleton()
    }
}

// MARK: - Status helpers

@available(iOS 15, macOS 13, visionOS 1, *)
extension OUDSTextArea.Status {

    /// The error message as an ``OUDSTextualContent``, whatever the case used (`nil` if not an error status)
    var errorMessage: OUDSTextualContent? {
        switch self {
        case let .error(message):
            message
        case .enabled, .loading, .readOnly, .disabled:
            nil
        }
    }
}
#endif
