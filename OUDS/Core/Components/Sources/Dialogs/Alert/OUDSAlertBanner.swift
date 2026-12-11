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

import OUDSFoundations
import OUDSThemesContract
import OUDSTokensSemantic
import SwiftUI

/// Alert banner is a component used to communicate important information, system states, or service updates across an interface.
/// It supports multiple semantic statuses, alignment options, actions, and responsive behaviours to ensure consistent communication across products
/// and platforms.
/// It includes functional icon and semantic colour, and may include as well a close button and/or action link.
///
/// ## Alignment
///
/// The horizontal alignment determines how the banner displays its content:
///
/// - **center**: Centers the label and supports an optional action link.
///
/// - **start**: Aligns the label and optional description to the leading edge. Supports a close button and an action link
/// at the top trailing edge or below the text.
///
/// With `.start`, `alignment` aligns the icon, text, and actions to the top (the default) or center of the banner.
///
/// ## Code samples
///
/// ```swift
///     // A horizontally centered banner with a positive status
///     OUDSAlertBanner(layout: .center(label: "Label", status: .positive))
///
///     // A horizontally centered banner with a negative status and an action link
///     OUDSAlertBanner(layout: .center(label: "Label",
///                                     status: .negative,
///                                     action: (label: "Action", onClick: { /* Do something */ })))
///
///     // A more complex alert banner for warning status with a description and a close action
///     // to dismiss the banner.
///     OUDSAlertBanner(layout: .start(label: "Warning",
///                                    status: .warning,
///                                    description: "Some details about the warning",
///                                    onClose: { /* Dismiss the banner */ }))
///
///     // Add an action link below the text
///     let actionLink = OUDSAlertBanner.ActionLink(text: "Action", position: .bottom) { /* Handle the action */ }
///     OUDSAlertBanner(layout: .start(label: "Label", actionLink: actionLink))
///
///     // Center the icon, text, and actions vertically in a leading-aligned banner
///     OUDSAlertBanner(layout: .start(label: "Label", actionLink: actionLink, alignment: .center))
/// ```
///
/// ## Rich text
///
/// All texts in the alert banner (label and description) can use rich text.
/// Strong text can be used sparingly within alert banner to highlight key information.
/// Underlined text must not be used for emphasis, as it is commonly associated with links.
/// If an hyperlink is needed within the content, the underlined style should be used.
/// Italic should be used with care, some brands do not allow it like Orange brand.
/// No other text styles should be used.
///
/// ## Accessibility considerations
///
/// Always check the results of rich text mode with high contrast, light and dark modes, and Voice Over vocalization.
///
/// ## Design documentation
///
/// [unified-design-system.orange.com](https://r.orange.fr/r/S-ouds-doc-alert-banner)
///
/// ## Themes rendering
///
/// ### Orange
///
/// ![An alert banner component in light and dark modes with Orange theme](component_alertBanner_Orange)
///
/// ### Orange Compact
///
/// ![An alert banner component in light and dark modes with Orange Compact theme](component_alertBanner_OrangeCompact)
///
/// ### Sosh
///
/// ![An alert banner component in light and dark modes with Sosh theme](component_alertBanner_Sosh)
///
/// ### Wireframe
///
/// ![An alert banner component in light and dark modes with Wireframe theme](component_alertBanner_Wireframe)
///
/// - Version: 1.0.0 (Figma component design version)
/// - Since: 4.0.0
@available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
public struct OUDSAlertBanner: View {

    // MARK: - Properties

    private let hasCenteredLayout: Bool
    private let label: OUDSTextualContent
    private let status: OUDSAlertStatus
    private let description: OUDSTextualContent?
    private let actionLink: Self.ActionLink?
    private let verticalAlignment: Self.VerticalAlignment
    private let onClose: (() -> Void)?

    let disableVoiceOverAnnouncement: Bool
    static let textsAccessibilityPriority = 300.0
    static let actionLinkAccessibilityPriority = 200.0
    static let closeButtonAccessibilityPriority = 100.0

    @Environment(\.theme) private var theme

    // MARK: - Enums

    /// Defines the banner's horizontal alignment and the content available for each alignment:
    ///
    /// - **center**: Centers the label and supports an optional action link.
    ///
    /// - **start**: Aligns the label and optional description to the leading edge. Supports a close button and an action link
    /// at the top trailing edge or below the text.
    ///
    /// - Since: 4.0.0
    @available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
    @frozen public enum HorizontalAlignment {

        /// Creates a horizontally centered banner.
        ///
        /// ```swift
        ///     OUDSAlertBanner(layout: .center(label: "Success! Your form was submitted.", status: .positive))
        /// ```
        ///
        /// - Parameters:
        ///   - label: Label displayed in the alert banner. Main message that should be short, clear, and readable at a glance.
        ///   - status: The status of the alert banner. Its background color and its icon color are based on this status. Defaults to `warning`.
        ///   - action: An optional action to be displayed at trailing of the alert banner. It can be used to trigger an action.
        case center(label: OUDSTextualContent, status: OUDSAlertStatus = .warning, action: (label: String, onClick: () -> Void)? = nil)

        /// Creates a leading-aligned banner.
        ///
        /// ```swift
        ///     OUDSAlertBanner(layout: .start(label: "Mobile network unavailable",
        ///                                    status: .warning,
        ///                                    description: "Calls and mobile data may not work. Try again in a few minutes."))
        /// ```
        ///
        /// - Parameters:
        ///   - label: Label displayed in the alert banner. Main message that should be short, clear, and readable at a glance.
        ///   - status: The status of the alert banner. Its background color and its icon color are based on this status. Defaults to `warning`.
        ///   - description: An optional supplementary text in an alert banner. Use only when additional detail or guidance is needed beyond the label. It should remain
        ///   short, clear and scannable, helping the user to understand what happened and what he can do next.
        ///   - actionLink: An optional action link to be displayed in the alert message. It can be used to trigger an action.
        ///   - alignment: The vertical alignment of the icon, text, and actions. Defaults to `.top`.
        ///   - onClose: An optional callback invoked when the close button is clicked. If `nil`, the close button is not displayed .
        case start(label: OUDSTextualContent,
                   status: OUDSAlertStatus = .warning,
                   description: OUDSTextualContent? = nil,
                   actionLink: OUDSAlertBanner.ActionLink? = nil,
                   alignment: OUDSAlertBanner.VerticalAlignment = .top,
                   onClose: (() -> Void)? = nil)
    }

    /// Defines the vertical alignment of the leading, trailing, and text containers within the banner.
    /// - Since: 4.0.0
    @available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
    @frozen public enum VerticalAlignment {
        /// Containers are aligned to the top of the banner.
        /// Best suited when the text has multiple lines and
        /// leading/trailing elements should stay anchored at the top.
        case top

        /// Containers are vertically centered within the banner.
        case center
    }

    // MARK: - Action

    // swiftlint:disable nesting
    /// Used to describe the action link display in the `OUDSAlertBanner`
    /// - Since: 4.0.0
    @available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
    @frozen public struct ActionLink {

        /// The position of an `OUDSAlertBanner.ActionLink`in the alert banner.
        @frozen public enum Position {
            /// The link is displayed at the bottom of the alert banner below the main message content.
            case bottom

            /// The link is displayed at the top-end corner of the alert banner.
            case topTrailing
        }

        let text: String
        let position: Position
        let action: () -> Void

        /// Creates an action link with text and associated action in a desired position.
        ///
        /// - Parameters:
        ///   - text: The text (could be the URL)
        ///   - position: `OUDSAlertBanner.ActionLink.Position` of the link within the alert banner, defaults to `.topTrailing`.
        ///   - action: The action to process when clicked
        public init(text: String, position: Position = .topTrailing, action: @escaping () -> Void) {
            if text.isEmpty {
                OL.warning("The action link text for the OUDSAlertBanner is empty, avoid using it in that case.")
            }
            self.text = text
            self.action = action
            self.position = position
        }
    }

    // swiftlint:enable nesting

    // MARK: - Initializers

    /// Creates an alert banner with the specified horizontal alignment and content.
    ///
    /// - Parameters:
    ///    - layout: The horizontal alignment and content of the banner.
    ///    - disableVoiceOverAnnouncement: Disables the automatic VoiceOver announcement of the banner when it appears. Default is `false`.
    public init(layout: OUDSAlertBanner.HorizontalAlignment, disableVoiceOverAnnouncement: Bool = false) {
        hasCenteredLayout = layout.isCentered
        label = layout.label
        status = layout.status
        description = layout.description
        actionLink = layout.actionLink
        verticalAlignment = layout.verticalAlignment
        self.disableVoiceOverAnnouncement = disableVoiceOverAnnouncement
        onClose = layout.onClose

        if label.isEmpty {
            OL.warning("The label for the OUDSAlertBanner must not be empty!")
        }
    }

    // MARK: - Body

    public var body: some View {
        HStack(alignment: stackAlignment, spacing: theme.alert.spaceColumnGap) {
            AlertBannerLeadingIcon(status: status)

            AlertBannerContent(hasCenteredLayout: hasCenteredLayout,
                               label: label,
                               status: status,
                               description: description,
                               actionLink: actionLink,
                               disableVoiceOverAnnouncement: disableVoiceOverAnnouncement,
                               onClose: onClose)

            AlertBannerActionContainer(actionLink: actionLink, onClose: onClose, status: status)
        }
        .gridMargin(.horizontal)
        .frame(minWidth: theme.alert.sizeMinWidth, maxWidth: .infinity, minHeight: minHeight, alignment: frameAlignment)
        .modifier(AlertBannerBackgroundModifier(status: status))
        .accessibilityElement(children: .contain)
        .skeleton()
        .componentDebugOverlay()
    }

    // MARK: - Helpers

    private var minHeight: SizeSemanticToken {
        actionLink?.position == .bottom ? theme.alert.sizeMinHeightBottomAction : theme.alert.sizeMinHeight
    }

    private var frameAlignment: SwiftUI.Alignment {
        hasCenteredLayout ? .center : .leading
    }

    private var stackAlignment: SwiftUI.VerticalAlignment {
        switch verticalAlignment {
        case .top:
            .top
        case .center:
            .center
        }
    }
}
