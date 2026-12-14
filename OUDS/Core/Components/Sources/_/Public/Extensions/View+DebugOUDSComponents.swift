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

import SwiftUI

// MARK: - Debug ODUS components flag

extension EnvironmentValues {
    @Entry var debugOUDSComponents: Bool = false
}

// MARK: - Extensinon of View

extension View {

    /// Highlights OUDS components in this view and its descendants for visual debugging.
    ///
    /// - Parameter enabled: Whether to highlight OUDS components. Defaults to `true`.
    /// - Returns: A view with the OUDS debug setting applied.
    /// - Since: 4.0.0
    @available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
    public func debugOUDSComponents(_ enabled: Bool = true) -> some View {
        environment(\.debugOUDSComponents, enabled)
    }

    func componentDebugOverlay() -> some View {
        modifier(ComponentDebugOverlay())
    }
}

// MARK: - Component Debug Overlay

struct ComponentDebugOverlay: ViewModifier {

    static let borderColor = Color.purple
    static let overlayColor = borderColor.opacity(0.15)
    static let borderWidth: CGFloat = 1

    @Environment(\.debugOUDSComponents) private var debugComponent

    func body(content: Content) -> some View {
        content.overlay {
            if debugComponent {
                Rectangle()
                    .fill(Self.overlayColor)
                    .border(Self.borderColor, width: Self.borderWidth)
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
            }
        }
    }
}
