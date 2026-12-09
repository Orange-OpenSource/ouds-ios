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

/// Describes the loader of an ``OUDSActionCard`` in loading state.
/// Could be a determinate or indeterminate progress indicator.
///
/// - Since: 4.0.0
@available(iOS 15, macOS 13, visionOS 1, watchOS 11, tvOS 16, *)
@frozen public struct OUDSActionCardLoader: View {

    // MARK: Properties

    private let progress: Double?

    private static let progressIndicatorSize: CGFloat = 40

    // MARK: Initializer

    /// Loader desription if card is in loading state.
    ///
    /// - Parameter progress: The loading progress, where 0.0 represents no progress and 1.0 represents full progress. Set this
    ///  value to `nil` to display a circular indeterminate progress indicator.
    public init(progress: Double? = nil) {
        self.progress = progress
    }

    // MARK: Body

    public var body: some View {
        if let progress {
            OUDSCircularProgressIndicator(progress: progress,
                                          status: .accent,
                                          track: false,
                                          animated: true,
                                          size: Self.progressIndicatorSize)
        } else {
            OUDSCircularProgressIndicator(status: .accent,
                                          track: false,
                                          gapSize: .default,
                                          size: Self.progressIndicatorSize)
        }
    }

    // MARK: - Helpers

    var loadingAccessibilityLabel: String {
        LoadingAccessibility.label(progress: progress)
    }
}
