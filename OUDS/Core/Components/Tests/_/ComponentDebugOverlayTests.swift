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
struct ComponentDebugOverlayTests {

    @Test
    func `border color is purple`() {
        #expect(ComponentDebugOverlay.borderColor == Color.purple)
    }

    @Test
    func `overlay color is purple at 15 percent opacity`() {
        #expect(ComponentDebugOverlay.overlayColor == Color.purple.opacity(0.15))
    }

    @Test
    func `border width is 1 point`() {
        #expect(ComponentDebugOverlay.borderWidth == 1)
    }
}
