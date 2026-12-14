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

@testable import OUDSComponents
import SwiftUI
import Testing

@MainActor
struct TypographyDefaultsTests {

    private let title = LocalizedStringKey("Title")

    @Test func codeUsesDefaultLocalizationTable() {
        let code = OUDSCode(LocalizedStringKey("ouds_test_default_table"), bundle: .module)
        #expect(code.text == "Text from the default table")
    }

    @Test func displayDefaults() {
        for display in [OUDSDisplay(text: "Title"), OUDSDisplay(title)] {
            #expect(display.size == .large)
        }
    }

    @Test func headingDefaults() {
        for heading in [OUDSHeading(text: "Title"), OUDSHeading(title)] {
            #expect(heading.size == .large)
            #expect(heading.hasMarker)
        }
    }

    @Test func coloredHeadingHasNoMarker() {
        for heading in [OUDSHeading(text: "Title", coloredText: "Title"), OUDSHeading(title, coloredText: "Title")] {
            #expect(heading.size == .large)
            #expect(!heading.hasMarker)
        }
    }

    @Test func bodyDefaults() {
        for body in [OUDSBody(text: "Title"), OUDSBody(title)] {
            #expect(body.size == .large)
            #expect(body.weight == .default)
        }
    }

    @Test func labelDefaults() {
        for label in [OUDSLabel(text: "Title"), OUDSLabel(title)] {
            #expect(label.size == .xLarge)
            #expect(label.weight == .default)
        }
    }
}
