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
@testable import OUDSComponents
import SwiftUI
import Testing

@MainActor
struct ActionDefaultsTests {

    @Test func buttonDefaults() {
        let title = LocalizedStringKey("Action")
        let image = OUDSImage(asset: Image(decorative: "icon"), accessibilityLabel: "Action")
        let buttons = [
            OUDSButton(text: "Action") {},
            OUDSButton(title) {},
            OUDSButton(image: image) {},
            OUDSButton(text: "Action", image: image) {},
            OUDSButton(title, image: image) {},
        ]

        for button in buttons {
            #expect(button.appearance == .default)
            #expect(button.style == .default)
            #expect(button.size == .default)
            #expect(!button.isFullWidth)
        }
    }

    @Test func interactionButtonDefaults() {
        let button = OUDSInteractionButton(action: {}, content: { _ in EmptyView() })
        #expect(!button.isReadOnly)
    }

    @Test func intentButtonDefaults() {
        guard #available(iOS 17, macOS 14, tvOS 17, *) else { return }
        let intent = TestIntent()
        let titleButton = OUDSIntentButton(intent: intent)
        let iconButton = OUDSIntentButton(iconOnly: OUDSImage(asset: Image(decorative: "icon")), intent: intent)

        for button in [titleButton, iconButton] {
            #expect(button.appearance == .default)
            #expect(button.style == .default)
            #expect(button.size == .default)
            #expect(!button.isFullWidth)
        }

        guard case .title(image: nil) = titleButton.label else {
            Issue.record("Expected the intent title without an image")
            return
        }
    }
}

@available(iOS 17, macOS 14, visionOS 1, watchOS 11, tvOS 17, *)
private struct TestIntent: AppIntent {
    static var title: LocalizedStringResource { "Action" }

    func perform() async throws -> some IntentResult {
        .result()
    }
}
