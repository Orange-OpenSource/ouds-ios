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

/// Localized loading label shared by several components like ``OUDSButton``, ``OUDSIntentButton`` and ``OUDSActionCard``.
enum LoadingAccessibility {

    static func label(progress: Double?) -> String {
        let loadingLabel = "core_common_loading_a11y".localized()
        guard let progress, !progress.isNaN else {
            return loadingLabel
        }

        let clamped = min(max(progress, 0.0), 1.0)
        let percent = Int((clamped * 100).rounded())
        let percentValue = "core_progressIndicator_percent_value".localized(with: percent)
        return "\(loadingLabel), \(percentValue)"
    }
}
