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
import OUDSThemesContract
import OUDSTokensSemantic
import SwiftUI

/// Renders the top-trailing indicator for `OUDSTextArea`.
///
/// Always reserves the same fixed-size slot regardless of status so the `HStack` width
/// never changes when switching between statuses — preventing height reflow.
///
/// - `.error` or `isOverLimit` → red alert icon (`ic_alert_important_fill`)
/// - `.loading` → `OUDSCircularProgressIndicator`, accessibility hidden
/// - all other statuses → invisible placeholder of the same size
struct TextAreaTrailingContainer: View {

    // MARK: - Properties

    let status: OUDSTextArea.Status
    let interactionState: TextAreaInteractionState
    /// `true` when the caller uses `.charactersMaxCount` and the text exceeds the limit.
    let isOverLimit: Bool
    /// `true` if the associated `OUDSTextArea` component does not have a placeholder nor a value, i.e. the label is small
    let isSmallLabel: Bool
    /// `true` if an extra space is reserved even if there is no error or progress indicator (OUDSTextArea)
    let showExtraTrailingSpace: Bool
    let isChatInput: Bool

    @Environment(\.theme) private var theme

    // MARK: - Body

    var body: some View {
        // Check if space must be reserved if there is no indicator (i.e. error icon or progress indicator)
        if showExtraTrailingSpace || hasIndicator {
            // Here, space must be reserved or an indicator should be presented:
            // The slot size is always button.sizeIconOnlyDefault + 2 × button.spaceInsetIconOnlyDefault (horizontal).
            // Content is swapped via opacity so the size is never zero — preventing layout shifts.
            ZStack {
                // Invisible placeholder — always present to hold the slot size.
                Color.clear
                    .frame(width: theme.button.sizeIconOnlyDefault + 2 * horizontalPadding,
                           height: theme.button.sizeIconOnlyDefault)

                if status.errorMessage != nil {
                    errorIcon
                } else if isOverLimit {
                    errorIcon
                } else if case let .loading(progress) = status {
                    TextInputCircularProgressIndicator(progress: progress)
                        .padding(.horizontal, horizontalPadding)
                        .padding(.vertical, verticalPadding)
                }
            }
            .frame(minWidth: isChatInput ? nil : theme.button.sizeMinWidthDefault)
        }
    }

    // MARK: - Helpers

    var hasIndicator: Bool {
        switch status {
        case .error, .loading:
            true
        default:
            isOverLimit
        }
    }

    private var errorIcon: some View {
        Image(decorative: "Component-alert-important-fill", bundle: theme.resourcesBundle)
            .resizable()
            .renderingMode(.template)
            .aspectRatio(contentMode: .fill)
            .foregroundColor(errorIconColor)
            .frame(width: theme.button.sizeIconOnlyDefault,
                   height: theme.button.sizeIconOnlyDefault,
                   alignment: .center)
            .padding(.horizontal, horizontalPadding)
            .padding(.vertical, verticalPadding)
    }

    private var errorIconColor: MultipleColorSemanticToken {
        switch interactionState {
        case .idle:
            theme.colors.actionNegativeEnabled
        case .focused:
            theme.colors.actionNegativePressed
        case .hover:
            theme.colors.actionNegativeHover
        }
    }

    private var horizontalPadding: SpaceSemanticToken {
        isChatInput ? theme.spaces.paddingInlineMedium : theme.button.spaceInsetIconOnlyDefault
    }

    private var verticalPadding: SpaceSemanticToken {
        if isChatInput { return theme.spaces.paddingBlock2xsmall }
        return isSmallLabel ? theme.textArea.spacePaddingBlockTrailingContainer : theme.textArea.spacePaddingBlockEmptyTrailingContainer
    }
}
#endif
