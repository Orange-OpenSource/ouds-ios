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

// swiftlint:disable file_length

/// A multiline composer for drafting and sending chat messages.
///
/// ``OUDSChatInput`` uses the text-entry behavior of ``OUDSTextArea`` and adds a send button
/// and optional action buttons below the editing area. The component calls the supplied
/// `sandAction` closure when the send button is tapped; it does not clear the text, validate
/// the message, or send it to a service. Implement those behaviors in the closure.
///
/// The editor starts at one line and grows until it reaches `numberOfLinesBeforeScroll`,
/// then scrolls its text. This parameter defaults to ``OUDSChatInput/MaxLines`` (10) for
/// both initializers. Choose a value from 2 through 10 to stay within the documented range.
///
/// The label, placeholder, helper text, helper link, outlined appearance, width constraint,
/// and enabled, loading, error, read-only, and disabled statuses follow ``OUDSTextArea``.
/// In read-only and disabled statuses, the send and optional action buttons are disabled too.
/// An error message replaces the helper text.
///
/// ## Additional action buttons
///
/// Pass `BottomIconButton` values to `bottomIconButton` to show app-specific actions before
/// the send button, such as adding an attachment. The buttons appear in the order provided.
/// Both initializers support this parameter.
///
/// ## Additional content slot
///
/// `bottomSlot` accepts optional custom content displayed between the additional icon buttons
/// and the send button. It is available on both initializers.
///
/// ## Fixed height (number of lines)
///
/// Set `numberOfLinesBeforeScroll` to choose how many lines can be visible before the editor scrolls.
/// It defaults to ``OUDSChatInput/MaxLines`` (10); values from 2 through 10 are the documented range.
/// For example, set `numberOfLinesBeforeScroll` to `4` for a shorter composer.
///
/// ## Code samples
///
/// ### Send a message
///
/// Handle sending and clearing the text in the send closure. This example also limits the
/// composer to four visible lines before the editor scrolls.
///
/// ```swift
/// @State var message = ""
///
/// OUDSChatInput(label: "Message",
///               text: $message,
///               placeholder: "Write a message",
///               numberOfLinesBeforeScroll: 4) {
///     guard !message.isEmpty else { return }
///     sendMessage(message)
///     message = ""
/// }
/// ```
///
/// ### Add an action and custom content
///
/// Additional icon buttons appear before the send button. `bottomSlot` places custom content
/// between those icons and the send button.
///
/// ```swift
/// OUDSChatInput(label: "Message",
///               text: $message,
///               bottomIconButton: [
///                   OUDSChatInput.BottomIconButton(image: OUDSImage(name: "functional-actions-attachment")) {
///                       selectAttachment()
///                   }
///               ],
///               bottomSlot: AnyView(Button("Add participant", action: addParticipant))) {
///     sendMessage(message)
/// }
/// ```
///
/// For helper text, character counts, helper links, and error messages, see ``OUDSTextArea``.
///
/// ## Design documentation
///
/// [unified-design-system.orange.com](https://r.orange.fr/r/S-ouds-doc-chat-input)
///
/// ## Themes rendering
///
/// ### Orange
///
/// ![A chat input component in light and dark modes with Orange theme](component_chatInput_Orange)
///
/// ### Orange Compact
///
/// ![A chat input component in light and dark modes with Orange Compact theme](component_chatInput_OrangeCompact)
///
/// ### Sosh
///
/// ![A chat input component in light and dark modes with Sosh theme](component_chatInput_Sosh)
///
/// ### Wireframe
///
/// ![A chat input component in light and dark modes with Wireframe theme](component_chatInput_Wireframe)
///
/// - Version: 1.0.0 (Figma component design version)
/// - Since: 1.4.0
@available(iOS 15, macOS 13, visionOS 1, *)
public struct OUDSChatInput: View {

    // MARK: - Properties

    let label: String
    let text: Binding<String>
    let placeholder: String?
    let helperText: OUDSTextArea.HelperText?
    let helperLink: OUDSTextArea.Helperlink?
    let status: OUDSTextArea.Status
    let bottomIconButton: [BottomIconButton]
    let bottomSlot: AnyView?
    let sandAction: () -> Void
    let isOutlined: Bool
    let constrainedMaxWidth: Bool
    let numberOfLinesBeforeScroll: Int

    /// The maximum number of lines visible before scroll
    public static let MaxLines: Int = 10

    @Environment(\.theme) private var theme

    /// An app-specific icon action displayed below the chat input, before the send button.
    public struct BottomIconButton: View {
        let image: OUDSImage
        let action: () -> Void
        let id: UUID

        /// Creates an additional chat input action.
        ///
        /// - Parameters:
        ///   - image: The icon displayed for the action.
        ///   - action: The closure called when the button is tapped.
        public init(image: OUDSImage, action: @escaping () -> Void) {
            self.image = image
            self.action = action
            id = UUID()
        }

        public var body: some View {
            OUDSButton(image: image, appearance: .minimal, size: .small, action: action)
        }
    }

    // MARK: - Initializers

    /// Creates a chat input with a string label.
    ///
    /// ```swift
    ///     OUDSChatInput(label: "Message", text: $message) { sendMessage(message) }
    /// ```
    ///
    /// - Parameters:
    ///    - label: The label displayed above the composer.
    ///    - text: The message being composed.
    ///    - placeholder: A hint displayed when `text` is empty. Defaults to `nil`.
    ///    - helperText: Optional supporting text or character limit, displayed below the composer.
    ///      An error status replaces it. Defaults to `nil`.
    ///    - helperLink: Optional link displayed below the helper text. Defaults to `nil`.
    ///    - bottomIconButton: Optional app-specific actions displayed before the send button.
    ///    - bottomSlot: Optional custom content displayed between the bottom icon buttons and the send button.
    ///    - isOutlined: When `true`, draws a full border on a transparent background. Defaults to `false`.
    ///    - constrainedMaxWidth: When `true`, limits the width to the theme's maximum text-area width.
    ///      Defaults to `false`.
    ///    - numberOfLinesBeforeScroll: The maximum number of visible lines before the editor scrolls. Defaults to ``OUDSChatInput/MaxLines`` (10); choose a value from 2 through 10.
    ///    - status: The composer status. Defaults to `.enabled`.
    ///    - sandAction: The closure called when the send button is tapped. It is responsible for
    ///      handling and, if needed, clearing the composed message.
    public init(label: String,
                text: Binding<String>,
                placeholder: String? = nil,
                helperText: OUDSTextArea.HelperText? = nil,
                helperLink: OUDSTextArea.Helperlink? = nil,
                bottomIconButton: [BottomIconButton] = [],
                bottomSlot: AnyView? = nil,
                isOutlined: Bool = false,
                constrainedMaxWidth: Bool = false,
                numberOfLinesBeforeScroll: Int = Self.MaxLines,
                status: OUDSTextArea.Status = .enabled,
                sandAction: @escaping () -> Void)
    {
        self.label = label
        self.text = text
        self.placeholder = placeholder
        self.helperText = helperText
        self.helperLink = helperLink
        self.bottomIconButton = bottomIconButton
        self.bottomSlot = bottomSlot
        self.isOutlined = isOutlined
        self.status = status
        self.constrainedMaxWidth = constrainedMaxWidth
        self.numberOfLinesBeforeScroll = numberOfLinesBeforeScroll
        self.sandAction = sandAction
    }

    // swiftlint:disable function_default_parameter_at_end
    /// Creates a chat input with a localized label, looking up the key in the given bundle.
    ///
    /// ```swift
    ///     OUDSChatInput(LocalizedStringKey("chat_input_label"), bundle: Bundle.module, text: $message) {
    ///         sendMessage(message)
    ///     }
    /// ```
    ///
    /// - Parameters:
    ///    - key: A `LocalizedStringKey` used to look up the label in the given bundle.
    ///    - tableName: The name of the `.strings` file, or `nil` for the default
    ///    - bundle: The bundle in which to look up the localized string. Defaults to `Bundle.main`.
    ///    - text: The message being composed.
    ///    - placeholder: A hint displayed when `text` is empty. Defaults to `nil`.
    ///    - helperText: Optional supporting text or character limit. Defaults to `nil`.
    ///    - helperLink: Optional link displayed below the helper text. Defaults to `nil`.
    ///    - bottomIconButton: Optional app-specific actions displayed before the send button.
    ///    - bottomSlot: Optional custom content displayed between the bottom icon buttons and the send button.
    ///    - isOutlined: When `true`, draws a full border on a transparent background. Defaults to `false`.
    ///    - constrainedMaxWidth: When `true`, limits the width to the theme's maximum text-area width.
    ///      Defaults to `false`.
    ///    - numberOfLinesBeforeScroll: The maximum number of visible lines before the editor scrolls. Defaults to ``OUDSChatInput/MaxLines`` (10); choose a value from 2 through 10.
    ///    - status: The composer status. Defaults to `.enabled`.
    ///    - sandAction: The closure called when the send button is tapped. It is responsible for
    ///      handling and, if needed, clearing the composed message.
    public init(_ key: LocalizedStringKey,
                tableName: String? = nil,
                bundle: Bundle = .main,
                text: Binding<String>,
                placeholder: String? = nil,
                helperText: OUDSTextArea.HelperText? = nil,
                helperLink: OUDSTextArea.Helperlink? = nil,
                bottomIconButton: [BottomIconButton] = [],
                bottomSlot: AnyView? = nil,
                isOutlined: Bool = false,
                constrainedMaxWidth: Bool = false,
                numberOfLinesBeforeScroll: Int = Self.MaxLines,
                status: OUDSTextArea.Status = .enabled,
                sandAction: @escaping () -> Void)
    {
        self.init(label: key.resolved(tableName: tableName, bundle: bundle),
                  text: text,
                  placeholder: placeholder,
                  helperText: helperText,
                  helperLink: helperLink,
                  bottomIconButton: bottomIconButton,
                  bottomSlot: bottomSlot,
                  isOutlined: isOutlined,
                  constrainedMaxWidth: constrainedMaxWidth,
                  numberOfLinesBeforeScroll: numberOfLinesBeforeScroll,
                  status: status,
                  sandAction: sandAction)
    }

    // swiftlint:enable function_default_parameter_at_end

    // MARK: Body

    public var body: some View {
        TextArea(label: label,
                 text: text,
                 placeholder: placeholder,
                 helperText: helperText,
                 helperLink: helperLink,
                 helperLinkDensity: .compact,
                 isOutlined: isOutlined,
                 constrainedMaxWidth: constrainedMaxWidth,
                 initialNumberOfLines: 1,
                 numberOfLinesBeforeScroll: numberOfLinesBeforeScroll,
                 showExtraTrailingSpace: false,
                 status: status,
                 bottomContent: bottomContent)
    }

    /// Build the bottom action area with customer buttons and the send button
    private var bottomContent: AnyView {
        AnyView(ChatInputBottomActions(sendAction: sandAction,
                                       iconButtons: bottomIconButton,
                                       slot: bottomSlot,
                                       status: status))
    }
}

// swiftlint:enable no_grouping_extension
#endif
