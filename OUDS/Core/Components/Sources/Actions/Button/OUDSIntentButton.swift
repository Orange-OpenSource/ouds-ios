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

import AppIntents
import SwiftUI

/// A button that runs an App Intent using SwiftUI's native intent button.
///
/// The button uses the intent's localized `title` as its visible text and accessibility label.
/// In the icon-only layout, the title is still used for accessibility. The button is disabled
/// while loading or while its skeleton is displayed.
///
/// Use this button for an App Intent, for example in an interactive widget or Live Activity.
/// For an action closure, use ``OUDSButton`` instead.
///
/// # Code samples
///
/// ```swift
///     OUDSIntentButton(intent: someAppIntent)
///     OUDSIntentButton(image: refreshIcon, appearance: .strong, intent: someAppIntent)
///     OUDSIntentButton(iconOnly: refreshIcon, size: .small, intent: someAppIntent)
/// ```
///
/// - Version: 3.4.0 (Figma component design version)
/// - Since: 4.0.0
@available(iOS 17, macOS 14, visionOS 1, watchOS 11, tvOS 17, *)
public struct OUDSIntentButton<Intent: AppIntent>: View {

    private enum Label {
        case title(image: OUDSImage?)
        case icon(OUDSImage)
    }

    // MARK: - Properties

    private let label: Label
    private let appearance: OUDSButton.Appearance
    private let style: OUDSButton.Style
    private let size: OUDSButton.Size
    private let isFullWidth: Bool
    private let intent: Intent

    @Environment(\.skeletonState) private var skeletonState

    // MARK: - Initializers

    // Keep the intent last, like the action closure on OUDSButton.
    // swiftlint:disable function_default_parameter_at_end
    /// Creates a button with the intent's title and an optional image.
    ///
    /// - Parameters:
    ///   - image: The optional image displayed alongside the title.
    ///   - appearance: The button appearance.
    ///   - style: The button style.
    ///   - size: The button size.
    ///   - isFullWidth: Whether the button takes the full available width.
    ///   - intent: The App Intent to run when the button is triggered.
    public init(image: OUDSImage? = nil,
                appearance: OUDSButton.Appearance = .default,
                style: OUDSButton.Style = .default,
                size: OUDSButton.Size = .default,
                isFullWidth: Bool = false,
                intent: Intent)
    {
        self.init(label: .title(image: image), appearance: appearance, style: style, size: size, isFullWidth: isFullWidth, intent: intent)
    }

    /// Creates a button that displays only an icon and uses the intent's title for accessibility.
    ///
    /// - Parameters:
    ///   - image: The image to display instead of the title.
    ///   - appearance: The button appearance.
    ///   - style: The button style.
    ///   - size: The button size.
    ///   - isFullWidth: Whether the button takes the full available width.
    ///   - intent: The App Intent to run when the button is triggered.
    public init(iconOnly image: OUDSImage,
                appearance: OUDSButton.Appearance = .default,
                style: OUDSButton.Style = .default,
                size: OUDSButton.Size = .default,
                isFullWidth: Bool = false,
                intent: Intent)
    {
        self.init(label: .icon(image), appearance: appearance, style: style, size: size, isFullWidth: isFullWidth, intent: intent)
    }

    // swiftlint:enable function_default_parameter_at_end

    private init(label: Label,
                 appearance: OUDSButton.Appearance,
                 style: OUDSButton.Style,
                 size: OUDSButton.Size,
                 isFullWidth: Bool,
                 intent: Intent)
    {
        self.label = label
        self.appearance = appearance
        self.style = style
        self.size = size
        self.isFullWidth = isFullWidth
        self.intent = intent
    }

    // MARK: - Body

    public var body: some View {
        let title = Text(Intent.title)

        Button(intent: intent) {
            switch label {
            case .title(image: nil):
                ButtonText(text: title, size: size)
            case let .title(image: image?):
                ButtonTextAndIcon(text: title, image: image, size: size)
            case let .icon(image):
                ButtonIcon(image: image, size: size)
            }
        }
        .modifier(ButtonPresentation(appearance: appearance, style: style, size: size, isFullWidth: isFullWidth, accessibilityLabel: title))
        .disabled(skeletonState != nil)
    }
}
