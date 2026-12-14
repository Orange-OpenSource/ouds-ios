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

/// Text area is a UI element that allows to type, edit, or select longer blocks of textual data, such as comments, messages or descriptions;
/// by expanding vertically and offering more space to input text.
/// It provides a visual and interactive affordance for multiline text entry while supporting labels, placeholders, descriptions, and validation feedback.
///
/// ## Layout
///
/// Text area is based on several configurable UI elements:
///
/// - **label**: It is used to describe the purpose of the text area.
/// In some UI contexts, especially when space is limited or when the text area is part of a compact layout, the label can be hidden.
/// However, hiding the label should only be done if the purpose remains clear thanks to a placeholder or contextual icon
/// and if the label is still accessible to screen readers.
/// Hiding a label is a design choice that must balance visual simplicity and clarity of intent, without compromising inclusiveness or form guidance.
///
/// - **placeholder**: If the text of the text area is empty a placeholder provides a hint or guidance inside the field to suggest expected input.
///
/// ## Status
///
/// Five status are proposed for all layouts:
///
/// - **enabled (by default)**: Default neutral appearance, whether empty or filled.
/// It allows users to click, focus, and type freely without restrictions.
///
/// - **error**: The `error` status (`textualError(message:)`) indicates that the user input does not meet validation rules or
/// expected formatting. It provides immediate visual feedback, typically through a red border,
/// an error icon, and a clear, accessible error message positioned below the text area. The error message replaces the helper text.
///
/// - **loading**: The `loading` state indicates that the system is processing or retrieving data
/// related to the text entered. A progress indicator appears to inform the user that an action is in progress.
/// The field remains editable while loading.
///
/// - **readOnly**: The `readOnly` status lets the text visible but not editable.
///
/// - **disabled**: In `disabled` status, the field is non-interactive and grayed out to indicate it cannot be changed.
/// Note the SwiftUI `View.disabled()` is ignored.
///
/// ## Helpers
///
/// - **Helper text (plain)**: A supporting text conveys additional information about the text area,
/// such as how it will be used. It should ideally only take up a single line, though may wrap
/// to multiple lines if required, and be either persistently visible or visible only on focus.
///
/// - **Helper text (characters max count)**: Uses an internal message displaying the count of remaining characters depending to the given value.
/// This is a specific iOS library feature with 1.4.0
///
/// - **Helper link**: If the helper text is not sufficient, it's possible to offer the user
/// an additional help link (the link can be external or open a modal).
///
/// ## Accessibility considerations
///
/// By default no haptics are done by the component.
/// However you should think about cases where you will have to make the devices vibrate.
/// You can refer to the [Human Interface Guidelines of Apple](https://developer.apple.com/design/human-interface-guidelines/playing-haptics).
///
/// ## Mandatory field indication
///
/// If all fields are mandatory (several fields present): display the message "All fields are mandatory" at the top of your form.
/// Do not use an asterisk at the end of each field label, nor the word "mandatory."
///
/// If not all fields are mandatory (several fields present): display the message "All fields marked with an \* are mandatory" at the top of your form.
/// Use an asterisk (\*) at the end of each mandatory field label, and ensures this is well vocalized.
///
/// UI rendering of the asterisk must be done with *bold font weight* and *negative content color* (red on light backgrounds).
///
/// Use the mention "(optional)" at the end of each optional field label. Note that this rule is not systematic, it remains an option, to be used if needed.
///
/// If there is only one field in the form, or if the mandatory nature is obvious,
/// no mention is necessary since the fields are essential to the form's functionality.
///
/// ## Outlined style
///
/// By **default**, the text area uses a subtle background fill and a bottom border only, creating a softer and more contained look.
///
/// When **outlined**, the text area uses a transparent background and a visible stroke on all four sides.
/// This style may be appropriate for contexts where inputs need to feel lightweight and unobtrusive,
/// for example inside a card, a dialog, or a filtering panel.
///
/// ```swift
///     // An outlined text area
///     OUDSTextArea(label: "Comments", text: $text, isOutlined: true)
/// ```
///
/// ## Fixed height
///
/// By **default**, the text area grows vertically as the user types, up to a maximum height defined by the
/// design system (token `sizeMaxHeightInput`). Once that height is reached, the content becomes scrollable.
///
/// When `constrainedMaxHeight` is set to `true`, the maximum height is capped to the **minimum** height
/// (token `sizeMinHeightInput`), keeping the component at a fixed, compact size at all times.
/// The content is immediately scrollable from the first overflow line.
///
/// This is useful in dense layouts — forms, filter panels, chat composers — where vertical space is at a premium.
///
/// ```swift
///     // Height is fixed to the minimum (no vertical growth)
///     OUDSTextArea(label: "Comments", text: $text, constrainedMaxHeight: true)
/// ```
///
/// ## Rich text
///
/// Rich text can be used for error and helper texts.
/// The helper text (`HelperText.textual(_:)`) and the error message (`Status.textualError(message:)`) are ``OUDSTextualContent`` values:
/// a raw `String` (a string literal is enough), a localized string with `.localized(_:tableName:bundle:)` or a rich text with `.rich(_:)`
/// and an `AttributedString`.
///
/// Strong text can be used sparingly to highlight key information within the content.
/// No other text styles should be used.
/// Underlined text must not be applied manually (e.g. in error message), as it is commonly associated with hyperlinks and may mislead users.
///
/// ## Code samples
///
/// ```swift
///     // The text to display and edit
///     @State var text: String = ""
///
///     // Empty text and no placeholder
///     OUDSTextArea(label: "Comments", text: $text)
///
///     // Empty text with placeholder
///     OUDSTextArea(label: "Comments", text: $text, placeholder: "Describe your issue in detail")
///
///     // With a helper text, raw, localized or rich
///     OUDSTextArea(label: "Comments",
///                  text: $text,
///                  placeholder: "Describe your issue in detail",
///                  helperText: .textual("Maximum 500 characters."))
///     OUDSTextArea(label: "Comments", text: $text, helperText: .textual(.localized("comments_helper", bundle: Bundle.module)))
///     OUDSTextArea(label: "Comments",
///                  text: $text,
///                  helperText: .textual(.rich(AttributedString(markdown: "Maximum **500** characters.")))) // Manage in your side errors for init
///
///     // With a maximum character count — the component shows "X characters remaining" (bold)
///     // and switches to an error style when exceeded.
///     OUDSTextArea(label: "Comments",
///                  text: $text,
///                  helperText: .charactersMaxCount(500))
///
///     // With helper link
///     @Environment(\.openURL) private var openUrl
///
///     let helperLink = OUDSTextArea.Helperlink(text: "Helper Link") {
///        openUrl.callAsFunction(url)
///     }
///
///     OUDSTextArea(label: "Comments", text: $text, placeholder: "Placeholder", helperLink: helperLink)
///
///     // With error status
///     OUDSTextArea(label: "Comments", text: $text, status: .textualError(message: "This field can't be empty."))
///
///     // Outlined style
///     OUDSTextArea(label: "Comments", text: $text, isOutlined: true)
///
///     // Fixed height — no vertical growth
///     OUDSTextArea(label: "Comments", text: $text, constrainedMaxHeight: true)
/// ```
///
/// ## Design documentation
///
/// [unified-design-system.orange.com](https://r.orange.fr/r/S-ouds-doc-text-area)
///
/// ## Themes rendering
///
/// ### Orange
///
/// ![A text area component in light and dark modes with Orange theme](component_textArea_Orange)
///
/// ### Orange Compact
///
/// ![A text area component in light and dark modes with Orange Compact theme](component_textArea_OrangeCompact)
///
/// ### Sosh
///
/// ![A text area component in light and dark modes with Sosh theme](component_textArea_Sosh)
///
/// ### Wireframe
///
/// ![A text area component in light and dark modes with Wireframe theme](component_textArea_Wireframe)
///
/// - Version: 1.2.1 (Figma component design version)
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
    let sandAction: () -> Void
    let isOutlined: Bool
    let constrainedMaxWidth: Bool
    let constrainedMaxHeight: Bool

    @Environment(\.theme) private var theme

    public struct BottomIconButton: View {
        let image: OUDSImage
        let action: () -> Void
        let id: UUID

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

    /// Creates a text area.
    ///
    /// ```swift
    ///     OUDSTextArea(label: "Comments", text: $text)
    /// ```
    ///
    /// - Parameters:
    ///    - label: The label displayed above the text area. It describes the purpose of the input
    ///    - text: The text to display and edit
    ///    - placeholder: The text displayed when the text area is empty, by default is *nil*
    ///    - helperText: An optional helper text displayed below the text area. Use `.plain(_:)` for
    ///      arbitrary copy or `.charactersMaxCount(_:)` to show a bold character count. By default
    ///      is *nil*. Ignored when `status` is `.error`.
    ///    - helperLink: An optional helper link displayed below the helper text, by default is *nil*
    ///    - bottomIconButton: The [``BottomIconButton``] displayed at the bottom of the chat input
    ///     for additional customizable options. These actions are limited to three.
    ///    - isOutlined: When `true`, the text area uses a transparent background and a full-perimeter
    ///      border. When `false` (default), a subtle background fill and a bottom border only are used.
    ///    - constrainedMaxWidth: When `true`, the width is constrained to a maximum value defined by the design system.
    ///      When `false`, no specific width constraint is applied, allowing the component to size itself or follow external
    ///      modifier. Defaults to `false`.
    ///    - constrainedMaxHeight: When `true`, the maximum height is capped to the minimum height token (`sizeMinHeightInput`),
    ///      keeping the component at a fixed compact size. The content becomes immediately scrollable on overflow.
    ///      When `false` (default), the component grows up to `sizeMaxHeightInput` before scrolling.
    ///    - status: The current status of the text area, by default to set *enabled*
    ///    - sandAction: The  action called when sand button is clicked
    public init(label: String,
                text: Binding<String>,
                placeholder: String? = nil,
                helperText: OUDSTextArea.HelperText? = nil,
                helperLink: OUDSTextArea.Helperlink? = nil,
                bottomIconButton: [BottomIconButton] = [],
                isOutlined: Bool = false,
                constrainedMaxWidth: Bool = false,
                constrainedMaxHeight: Bool = true,
                status: OUDSTextArea.Status = .enabled,
                sandAction: @escaping () -> Void)
    {
        self.label = label
        self.text = text
        self.placeholder = placeholder
        self.helperText = helperText
        self.helperLink = helperLink
        self.bottomIconButton = bottomIconButton
        self.isOutlined = isOutlined
        self.status = status
        self.constrainedMaxWidth = constrainedMaxWidth
        self.constrainedMaxHeight = constrainedMaxHeight
        self.sandAction = sandAction
    }

    // swiftlint:disable function_default_parameter_at_end
    /// Creates a text area with a localized label, looking up the key in the given bundle.
    ///
    /// ```swift
    ///     OUDSTextArea(LocalizedStringKey("comments_label"), bundle: Bundle.module, text: $text)
    /// ```
    ///
    /// - Parameters:
    ///    - key: A `LocalizedStringKey` used to look up the label in the given bundle
    ///    - tableName: The name of the `.strings` file, or `nil` for the default
    ///    - bundle: The bundle in which to look up the localized string. Defaults to `Bundle.main`.
    ///    - text: The text to display and edit
    ///    - placeholder: The text displayed when the text area is empty, by default is *nil*
    ///    - helperText: An optional helper text, by default is *nil*
    ///    - helperLink: An optional helper link, by default is *nil*
    ///    - isOutlined: When `true`, the text area uses a full-perimeter border, defaults to `false`
    ///    - constrainedMaxWidth: When `true`, the width is constrained, defaults to `false`
    ///    - constrainedMaxHeight: When `true`, the height is fixed to the minimum token value, defaults to `false`
    ///    - status: The current status of the text area, default set to *enabled*
    ///    - sandAction: The  action called when sand button is clicked
    public init(_ key: LocalizedStringKey,
                tableName: String? = nil,
                bundle: Bundle = .main,
                text: Binding<String>,
                placeholder: String? = nil,
                helperText: OUDSTextArea.HelperText? = nil,
                helperLink: OUDSTextArea.Helperlink? = nil,
                isOutlined: Bool = false,
                constrainedMaxWidth: Bool = false,
                constrainedMaxHeight: Bool = false,
                status: OUDSTextArea.Status = .enabled,
                sandAction: @escaping () -> Void)
    {
        self.init(label: key.resolved(tableName: tableName, bundle: bundle),
                  text: text,
                  placeholder: placeholder,
                  helperText: helperText,
                  helperLink: helperLink,
                  isOutlined: isOutlined,
                  constrainedMaxWidth: constrainedMaxWidth,
                  constrainedMaxHeight: constrainedMaxHeight,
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
                 isOutlined: isOutlined,
                 constrainedMaxWidth: constrainedMaxWidth,
                 constrainedMaxHeight: constrainedMaxHeight,
                 minLinesNumber: 2,
                 showExtraTrailingSpace: false,
                 status: status,
                 bottomAction: bottomActionButtons)
    }

    /// Build the bottom action area with customer buttons and the send button
    private var bottomActionButtons: AnyView {
        AnyView(ChatInputBottomActions(sendAction: sandAction,
                                       iconButtons: bottomIconButton,
                                       status: status))
    }
}

// swiftlint:enable no_grouping_extension
#endif
