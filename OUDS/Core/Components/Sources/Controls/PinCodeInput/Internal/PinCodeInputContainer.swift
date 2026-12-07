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
import OUDSFoundations
import OUDSThemesContract
import OUDSTokensSemantic
import SwiftUI

struct PinCodeInputContainer: View {

    // MARK: - Properties

    /// The `Binding` exposing the final result when everything is written
    @Binding private var value: String
    /// Number of boxes / size of the code to write
    private let length: OUDSPinCodeInput.Length
    /// Flag to hide or show the written characters
    private let hiddenCharacters: Bool
    /// The status associated to the component, managing error cases
    private let status: OUDSPinCodeInput.Status
    /// If the outline layout must be applied on the container
    private let isOutlined: Bool
    /// If true, automatically focuses the first available field on appear
    private let autofocus: Bool

    /// To manage the focus between all fields
    @State private var focusedIndex: Int?
    /// The digits written one by one by the user before being exposed through `value`
    @State private var digits: [String]

    @Environment(\.theme) private var theme
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.skeletonState) private var skeletonState
    @Environment(\.verticalSizeClass) private var verticalSizeClass // NOTE: Seen as unused by Periphery, but is not
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass // NOTE: Seen as unused by Periphery, but is not

    // MARK: - Initializer

    init(_ value: Binding<String>,
         length: OUDSPinCodeInput.Length,
         hiddenCharacters: Bool,
         status: OUDSPinCodeInput.Status,
         isOutlined: Bool,
         autofocus: Bool)
    {
        _value = value
        self.length = length
        self.hiddenCharacters = hiddenCharacters
        self.status = status
        self.isOutlined = isOutlined
        self.autofocus = autofocus

        // Warning if value is longer than the expected length
        let rawValue = value.wrappedValue
        if rawValue.count > length.rawValue {
            OL.warning("The given value '\(rawValue)' for OUDSPinCodeInput has \(rawValue.count) digits but length is \(length.rawValue). Extra digits will be ignored.")
        }

        // Pre-fill digits from value, filtered to digits only and clamped to length
        let filled = rawValue
            .filter(\.isNumber)
            .prefix(length.rawValue)
            .map(String.init)

        // Pad with empty strings if value is shorter than length
        var initial = Array(repeating: "", count: length.rawValue)
        for (i, digit) in filled.enumerated() {
            initial[i] = digit
        }
        _digits = State(initialValue: initial)
    }

    // MARK: - Body

    @ViewBuilder
    var body: some View {
        // Skeleton state: no UITextField (no focus, no keyboard, no VoiceOver) for eco-design
        if skeletonState != nil {
            skeletonRow
        } else {
            inputRow
        }
    }

    /// One skeleton box per digit, with the same layout as the real fields
    private var skeletonRow: some View {
        HStack(spacing: theme.pinCodeInput.spaceColumnGapDigitInput) {
            ForEach(0 ..< length.rawValue, id: \.self) { _ in
                OUDSSkeleton(securityMargin: false, shape: RoundedRectangle(cornerRadius: borderRadius))
                    .frame(
                        minWidth: theme.pinCodeInput.sizeMinWidthDigitInput,
                        maxWidth: theme.pinCodeInput.sizeMaxWidthDigitInput,
                        minHeight: theme.textInput.sizeMinHeight,
                        maxHeight: theme.textInput.sizeMinHeight)
            }
        }
    }

    private var inputRow: some View {
        HStack(spacing: theme.pinCodeInput.spaceColumnGapDigitInput) {
            ForEach(0 ..< length.rawValue, id: \.self) { index in
                digitField(at: index)
                    .frame(
                        minWidth: theme.pinCodeInput.sizeMinWidthDigitInput,
                        maxWidth: theme.pinCodeInput.sizeMaxWidthDigitInput,
                        minHeight: theme.textInput.sizeMinHeight,
                        maxHeight: theme.textInput.sizeMinHeight) // FIXME: Mandatory but not in specs of #998, otherwise no limits
                    .background(
                        RoundedRectangle(cornerRadius: borderRadius)
                            .fill(backgroundColor(focused: focusedIndex == index)))
                    .contentShape(Rectangle())
                    .foregroundColor(foregroundColor)
                    .modifier(PinCodeInputBorderModifier(isOutlined: isOutlined, isError: isError, isFocused: focusedIndex == index))
                // NOTE: no SwiftUI .accessibilityLabel here — it is silently ignored on UIViewRepresentable.
                // The label and value are set directly on the UITextField inside BackspaceDetectingTextField.
            }
        }
        // Accessibility grouping is applied conditionally:
        // - When VoiceOver is active, we wrap the row in a `.contain` group with a global label
        //   ("Enter the code with N digits"), so VoiceOver announces the group and lets the user
        //   swipe into it to reach each digit individually.
        // - When VoiceOver is NOT active (typical Full Keyboard Access scenario), we deliberately
        //   avoid `.accessibilityElement(children: .contain)`. That modifier creates a
        //   UIAccessibilityContainer barrier that hides the underlying UITextField children from
        //   UIKit's focus system, making the whole component unreachable by Tab/Shift+Tab in FKA.
        //   Without the container, each `UITextField` inside `BackspaceDetectingTextField` is a
        //   native `UIFocusItem` and can be reached natively by FKA Tab navigation.
        .modifier(PinCodeInputVoiceOverGroupModifier(groupLabel: groupAccessibilityLabel))
        .onAppear {
            // Focus on the first empty field if:
            // - autofocus is enabled (empty value case)
            // - considering also if value was pre-filled (we always focus the first empty field in that case)
            guard autofocus else { return }
            DispatchQueue.main.async {
                if let firstEmpty = digits.firstIndex(where: { $0.isEmpty }) {
                    // Focus on the first empty field
                    focusedIndex = firstEmpty
                } else {
                    // All fields are filled, focus on the last one
                    focusedIndex = length.rawValue - 1
                }
            }
        }
    }

    // MARK: - Helpers

    private var isError: Bool {
        status != .enabled
    }

    // MARK: - Colors

    private var foregroundColor: MultipleColorSemanticToken {
        if isError {
            theme.colors.surfaceStatusNegativeMuted
        } else { // Not outlined, no error
            theme.colors.actionSupportEnabled
        }
    }

    private var borderRadius: BorderRadiusSemanticToken {
        theme.tuning.hasRoundedInputs ? theme.textInput.borderRadiusRounded : theme.textInput.borderRadiusDefault
    }

    private func backgroundColor(focused: Bool) -> Color {
        if isOutlined {
            .clear
        } else if isError {
            theme.colors.surfaceStatusNegativeMuted.color(for: colorScheme)
        } else if focused {
            theme.colors.actionSupportPressed.color(for: colorScheme)
        } else { // Not outlined, no error
            theme.colors.actionSupportEnabled.color(for: colorScheme)
        }
    }

    // MARK: - A11Y

    private func accessibilityValue(for index: Int) -> String { // NOTE: Seen as unused by Periphery, but is not
        let value = digits[index]
        if value.isEmpty {
            return "core_pinCodeInput_empty_a11y".localized()
        } else {
            return value
        }
    }

    /// Returns the accessibility label for a digit field at the given index.
    /// e.g. "Digit 1", "Chiffre 2", "الرقم 3" (localized).
    /// This is forwarded directly to the UITextField — SwiftUI accessibility modifiers
    /// are silently ignored on UIViewRepresentable.
    ///
    /// - Parameter index: The 0-based index of the digit field
    /// - Returns: The localized positional label
    private func accessibilityLabel(for index: Int) -> String { // NOTE: Seen as unused by Periphery, but is not
        "core_pinCodeInput_digitLabel_a11y_\(index + 1)".localized()
    }

    /// Returns the accessibility label for the group container of all digit fields.
    /// e.g. "Enter the 6-digit code" (localized, driven by the component's `length`).
    /// - Returns: String
    private var groupAccessibilityLabel: String {
        let groupLabel = "core_pinCodeInput_groupLabel_a11y" <- length.rawValue
        let errorDescription = switch status {
        case .enabled:
            ""
        case let .error(message):
            ", " + message
        case let .richError(richMessage):
            ", " + String(richMessage.characters)
        case let .textualError(textualContent):
            ", " + textualContent.rawValue
        }
        return groupLabel + errorDescription
    }

    private func announceFocusChanged(forInputAt index: Int) {
        let message = "core_pinCodeInput_digitLabel_a11y_\(index + 1)".localized()
        VoiceOverUtils.announce(message)
    }

    // MARK: - Digits fields

    /// Returns the string to display for a digit field:
    /// - ``OUDSPinCodeInput/placeholderCharacter`` for placeholder on not focused input
    /// - ``OUDSPinCodeInput/obfuscationCharacter`` for filled input
    /// - empty string for input focused without text yet
    ///
    /// - Parameter index: The index of the field
    /// - Returns: The character to display in the field
    private func displayText(for index: Int) -> String { // NOTE: Seen as unused by Periphery, but is not
        if digits[index].isEmpty {
            if focusedIndex == index {
                ""
            } else {
                OUDSPinCodeInput.placeholderCharacter
            }
        } else {
            hiddenCharacters ? OUDSPinCodeInput.obfuscationCharacter : digits[index]
        }
    }

    private func digitField(at index: Int) -> some View {
        #if !os(macOS)
        // Compute at this level the typography to use to be sure environment values for size class
        // are retrieved in the suitable thread at the best moment
        let text = displayText(for: index)
        let isSymbol = text == OUDSPinCodeInput.placeholderCharacter || text == OUDSPinCodeInput.obfuscationCharacter
        let uiFont = Font.makeFont(
            family: isSymbol ? nil : theme.fontFamily,
            from: theme.fonts.labelModerateLarge,
            isCompact: horizontalSizeClass == .compact || verticalSizeClass == .compact)
        return BackspaceDetectingTextField(
            text: $digits[index],
            displayText: .constant(text),
            font: uiFont,
            index: index,
            a11yLabel: accessibilityLabel(for: index),
            a11yValue: accessibilityValue(for: index),
            isFocused: focusedIndex == index,
            shouldResignFocus: focusedIndex == nil,
            onFocusChanged: { isFocused in
                handleFocusChange(isFocused, at: index)
            },
            onBackspace: {
                handleBackspace(at: index)
            },
            onTextInserted: { inserted in
                handleTextInserted(inserted, at: index)
            })
            .foregroundColor(theme.colors.contentDefault)
            .accentColor(theme.colors.contentDefault)
            .padding(.vertical, theme.textInput.spacePaddingBlockDefault)
            .padding(.horizontal, theme.textInput.spacePaddingInlineDefault)
        #else
        // NOTE: Source code must be compilable on macOS to build the doc...
        EmptyView()
        #endif
    }

    private func handleFocusChange(_ isFocused: Bool, at index: Int) { // NOTE: Seen as unused by Periphery, but is not
        if isFocused {
            focusedIndex = index
        } else if focusedIndex == index {
            focusedIndex = nil
        }
    }

    /// To handle the backspace button, i.e. the keyboard feature to go back and remove
    ///
    /// It handles two scenarios:
    /// 1. If current field is empty: clear the previous field and move focus back
    /// 2. If current field has content: clear it and keep focus on current field
    ///
    /// We use DispatchQueue.main.async to defer state modifications and avoid the
    /// "Modifying state during view update" warning, since this is called from
    /// UIKit's deleteBackward() which happens during the view update cycle.
    ///
    /// - Parameter index: The index of the field
    private func handleBackspace(at index: Int) { // NOTE: Seen as unused by Periphery, but is not
        let wasEmpty = digits[index].isEmpty

        DispatchQueue.main.async {
            if wasEmpty {
                if index > 0 {
                    let previousIndex = index - 1
                    digits[previousIndex] = ""
                    value = ""
                    focusedIndex = previousIndex
                    announceFocusChanged(forInputAt: previousIndex)
                }
            } else {
                digits[index] = ""
                value = ""
                focusedIndex = index
                announceFocusChanged(forInputAt: index)
            }
        }
    } //  \("˚☐˚)/ ⊹₊⟡⋆

    /// Manages any text insertion: one digit (normal typing) or several (autofill, keyboard suggestions, copy/paste).
    ///
    /// - Parameters:
    ///   - text: The chain of digits inserted (filtered, only figures)
    ///   - index: Index of the field which got the insertion
    private func handleTextInserted(_ text: String, at index: Int) { // NOTE: Seen as unused by Periphery, but is not
        let available = length.rawValue - index
        let toDistribute = text.prefix(available)

        for (offset, char) in toDistribute.enumerated() {
            digits[index + offset] = String(char)
        }

        if let completedValue = Self.completedValue(from: digits, length: length.rawValue) {
            value = completedValue
            focusedIndex = nil
        } else {
            value = ""
            let nextIndex = index + toDistribute.count
            focusedIndex = nextIndex < length.rawValue ? nextIndex : length.rawValue - 1
            announceFocusChanged(forInputAt: focusedIndex ?? nextIndex)
        }
    } //  \("˚☐˚)/ ⊹₊⟡⋆

    static func completedValue(from digits: [String], length: Int) -> String? { // NOTE: Seen as unused by Periphery, but is not
        let activeDigits = digits.prefix(length)
        guard activeDigits.count == length, activeDigits.allSatisfy({ !$0.isEmpty }) else { return nil }
        return activeDigits.joined()
    }
}

// MARK: - VoiceOver-only Grouping Modifier

/// Applies `.accessibilityElement(children: .contain)` and a group label ONLY when VoiceOver is running.
///
/// The PIN code component is a row of `BackspaceDetectingTextField` (a `UIViewRepresentable` wrapping
/// a custom `UITextField`). We want two different accessibility behaviours:
///
/// - **VoiceOver ON**: expose the whole row as a single container with a spoken group label
///   ("Enter the code with N digits"). The user can then swipe inside the container to reach and
///   vocalize each digit individually.
///
/// - **VoiceOver OFF (typical Full Keyboard Access scenario)**: do **not** apply `.contain`.
///   That modifier creates a `UIAccessibilityContainer` barrier which hides every underlying
///   `UITextField` from UIKit's focus system, making the whole component unreachable by Tab in FKA.
///   Without it, each `UITextField` remains a native `UIFocusItem` and is reached directly by
///   FKA navigation, one digit at a time.
struct PinCodeInputVoiceOverGroupModifier: ViewModifier {

    // NOTE: People needing both Full Keyboard Access and VoiceOver simultaneously will get the
    // VoiceOver behaviour (grouped container). See https://github.com/Orange-OpenSource/ouds-ios/issues/1631

    let groupLabel: String

    @Environment(\.accessibilityVoiceOverEnabled) private var isVoiceOverEnabled

    @ViewBuilder
    func body(content: Content) -> some View {
        if isVoiceOverEnabled {
            content
                .accessibilityElement(children: .contain)
                .accessibilityLabel(groupLabel)
        } else {
            // Do not add a container: keep each UITextField natively focusable by FKA.
            // (┛ಠ_ಠ)┛彡┻━┻
            content
        }
    }
}

#endif
