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
#if canImport(UIKit)
import UIKit
#endif

struct TextAreaInputText: View {

    // MARK: - Properties

    let placeholder: String
    let text: Binding<String>
    let status: OUDSTextArea.Status
    let minLinesNumber: Int
    let constrainedMaxHeight: Bool
    static let maxNumberOfLinesBeforeStroll = 10
    static let maxNumberOfLinesConstainedBeforeStroll = 2

    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.additionalTraits) private var additionalTraits
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass

    // MARK: - Body

    var body: some View {
        ZStack(alignment: .topLeading) {
            // Placeholder shown when empty — uses the full TypographyModifier so the text
            // size and visual weight match what the user will type.
            if text.wrappedValue.isEmpty {
                Text(placeholder)
                    .labelDefaultLarge(theme)
                    .foregroundStyle(placeholderColor)
                    .allowsHitTesting(false)
                    .accessibilityHidden(true)
            }

            // Native TextEditor.
            // - .padding cancels UITextView's 8pt top/bottom inset and 5pt leading/trailing lineFragmentPadding.
            rawTextEditor
                .labelModerateLarge(theme)
                .foregroundColor(inputTextColor)
                .tint(cursorColor.color(for: colorScheme))
                .clipped()
                .padding(EdgeInsets(top: -8, leading: -5, bottom: -8, trailing: -5))
                .clipped()
                .frame(minHeight: minHeight)
                .frame(maxHeight: maxHeight)
                .accessibilityAddTraits(additionalTraits)
        }
    }

    private var lineHeight: CGFloat {
        let sementiToken = if horizontalSizeClass == .compact || verticalSizeClass == .compact {
            theme.fonts.labelModerateLarge.compact
        } else {
            theme.fonts.labelModerateLarge.regular
        }

        return sementiToken.lineHeight * dynamicTypeSize.percentageRate / 100
    }

    private var minHeight: CGFloat {
        lineHeight * CGFloat(minLinesNumber)
    }

    private var maxHeight: CGFloat {
        let withConstrainedHeight = CGFloat(max(minLinesNumber, Self.maxNumberOfLinesConstainedBeforeStroll))
        let withoutConstrainedHeight = CGFloat(Self.maxNumberOfLinesBeforeStroll)
        let numberOfLines = (constrainedMaxHeight ? withConstrainedHeight : withoutConstrainedHeight)

        return numberOfLines * lineHeight
    }

    // MARK: - Private helpers

    @ViewBuilder
    private var rawTextEditor: some View {
        let usedText = status == .disabled || status == .readOnly ? .constant(text.wrappedValue) : text
        let editor = TextEditor(text: usedText)
        if #available(iOS 16, macOS 13, *) {
            editor.scrollContentBackground(.hidden)
        } else {
            editor
        }
    }

    private var placeholderColor: MultipleColorSemanticToken {
        switch status {
        case .enabled, .error, .readOnly, .loading:
            theme.colors.contentMuted
        case .disabled:
            theme.colors.actionDisabled
        }
    }

    private var cursorColor: MultipleColorSemanticToken {
        switch status {
        case .error:
            theme.colors.actionNegativePressed
        default:
            theme.colors.contentDefault
        }
    }

    private var inputTextColor: MultipleColorSemanticToken {
        switch status {
        case .enabled, .error, .readOnly, .loading:
            theme.colors.contentDefault
        case .disabled:
            theme.colors.actionDisabled
        }
    }
}
#endif
