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

// MARK: - Tag configuration

extension OUDSTag {

    /// Defines the shape of an `OUDSTag` or `OUDSCategoricalTag`.
    /// - Since: 0.18.0
    @frozen public enum Shape {
        /// A tag with sharp, square corners.
        /// Squared tags provide a more formal, structured, or technical feel. They are often used in business contexts to label promotions, offers, or important notices.
        case square

        /// A tag with fully rounded corners, creating a pill-shaped appearance.
        /// Rounded tags offer a softer and more approachable look, suitable for most modern interfaces.
        case rounded
    }

    /// Defines the size of an `OUDSTag` or `OUDSCategoricalTag`.
    /// - Since: 0.18.0
    @frozen public enum Size {
        /// The standard tag size, suitable for most use cases and offering good readability.
        case `default`

        /// A compact tag with reduced height and font size. Used when saving space is important or when grouping elements visually.
        case small
    }
}

// MARK: - Tag Content

/// A tag label with either its regular configuration or a loading indicator.
enum TagContent<Configuration> {
    case regular(label: String, configuration: Configuration)
    case loading(label: String, progress: Double?)

    var label: String {
        switch self {
        case let .regular(label, _), let .loading(label, _):
            label
        }
    }

    var isLoading: Bool {
        if case .loading = self {
            return true
        }
        return false
    }

    var accessibilityLabel: String {
        if isLoading {
            label + ", " + "core_common_loading_a11y".localized()
        } else {
            label
        }
    }
}
