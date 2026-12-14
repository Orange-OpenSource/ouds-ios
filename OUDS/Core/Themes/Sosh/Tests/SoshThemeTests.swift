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

import OUDSThemesContract
@testable import OUDSThemesSosh
import Testing

/// Check if the theme has the default configuration and tokens providers with the expected types.
struct SoshThemeTests {

    private var theme: SoshTheme

    init() {
        theme = SoshTheme()
    }

    // MARK: - Tests - Misc.

    @Test func themeName() throws {
        #expect(theme.name == "Sosh")
    }

    // MARK: - Tests - Theme tuning

    @Test func defaultTuningOfSoshTheme() {
        let tuning = theme.tuning
        #expect(tuning == Tuning.allRounded)
    }

    // MARK: - Tests - Semantic tokens providers

    @Test func defaultBorderSemanticTokensProvider() {
        #expect(theme.borders is SoshThemeBorderSemanticTokensProvider)
    }

    @Test func defaultColorSemanticTokensProvider() {
        #expect(theme.colors is SoshThemeColorSemanticTokensProvider)
    }

    @Test func defaultColorModeSemanticTokensProvider() throws {
        let provider = try #require(theme.colorModes as? SoshThemeColorModeSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
    }

    @Test func defaultColorChartsSemanticTokensProvider() {
        #expect(theme.colorsCharts == nil)
    }

    @Test func defaultColorDecorativeSemanticTokensProvider() {
        #expect(theme.colorsDecorative == nil)
    }

    @Test func defaultEffectSemanticTokensProvider() {
        #expect(theme.effects is SoshThemeEffectSemanticTokensProvider)
    }

    @Test func defaultElevationSemanticTokensProvider() {
        #expect(theme.elevations is SoshThemeElevationSemanticTokensProvider)
    }

    @Test func defaultFontSemanticTokensProvider() {
        #expect(theme.fonts is SoshThemeFontSemanticTokensProvider)
    }

    @Test func defaultGridSemanticTokensProvider() {
        #expect(theme.grids is SoshThemeGridSemanticTokensProvider)
    }

    @Test func defaultOpacitySemanticTokensProvider() {
        #expect(theme.opacities is SoshThemeOpacitySemanticTokensProvider)
    }

    @Test func defaultDimensionSemanticTokensProvider() {
        #expect(theme.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSizeSemanticTokensProvider() throws {
        let provider = try #require(theme.sizes as? SoshThemeSizeSemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSpaceSemanticTokensProvider() throws {
        let provider = try #require(theme.spaces as? SoshThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    // MARK: - Tests - Component tokens providers

    @Test func defaultAccordionComponentTokensProvider() throws {
        let provider = try #require(theme.accordion as? SoshThemeAccordionComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultAlertComponentTokensProvider() throws {
        let provider = try #require(theme.alert as? SoshThemeAlertComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultBadgeComponentTokensProvider() throws {
        let provider = try #require(theme.badge as? SoshThemeBadgeComponentTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultBarComponentTokensProvider() throws {
        let provider = try #require(theme.bar as? SoshThemeBarComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
        #expect(provider.opacities is SoshThemeOpacitySemanticTokensProvider)
        #expect(provider.effects is SoshThemeEffectSemanticTokensProvider)
    }

    @Test func defaultBulletListComponentTokensProvider() throws {
        let provider = try #require(theme.bulletList as? SoshThemeBulletListComponentTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultButtonComponentTokensProvider() throws {
        let provider = try #require(theme.button as? SoshThemeButtonComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultCardComponentTokensProvider() throws {
        let provider = try #require(theme.card as? SoshThemeCardComponentTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
    }

    @Test func defaultCheckboxComponentTokensProvider() throws {
        let provider = try #require(theme.checkbox as? SoshThemeCheckboxComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
    }

    @Test func defaultChipComponentTokensProvider() throws {
        let provider = try #require(theme.chip as? SoshThemeChipComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultContainedTabsComponentTokensProvider() throws {
        let provider = try #require(theme.containedTabs as? SoshThemeContainedTabsComponentTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
        #expect(provider.opacities is SoshThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
        #expect(provider.elevations is SoshThemeElevationSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultDividerComponentTokensProvider() throws {
        let provider = try #require(theme.divider as? SoshThemeDividerComponentTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
    }

    @Test func defaultListItemComponentTokensProvider() throws {
        let provider = try #require(theme.listItem as? SoshThemeListItemComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
        #expect(provider.opacities is SoshThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultIconComponentTokensProvider() throws {
        let provider = try #require(theme.icon as? SoshThemeIconComponentTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
    }

    @Test func defaultLineTabsComponentTokensProvider() throws {
        let provider = try #require(theme.lineTabs as? SoshThemeLineTabsComponentTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
        #expect(provider.opacities is SoshThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultLinkComponentTokensProvider() throws {
        let provider = try #require(theme.link as? SoshThemeLinkComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultPinCodeInputComponentTokensProvider() throws {
        let provider = try #require(theme.pinCodeInput as? SoshThemePinCodeInputComponentTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultProgressIndicatorComponentTokensProvider() throws {
        let provider = try #require(theme.progressIndicator as? SoshThemeProgressIndicatorComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultQuantityInputComponentTokensProvider() throws {
        let provider = try #require(theme.quantityInput as? SoshThemeQuantityInputComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultRadioButtonComponentTokensProvider() throws {
        let provider = try #require(theme.radioButton as? SoshThemeRadioButtonComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
    }

    @Test func defaultSelectInputComponentTokensProvider() throws {
        let provider = try #require(theme.selectInput as? SoshThemeSelectInputComponentTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSkeletonComponentTokensProvider() throws {
        let provider = try #require(theme.skeleton as? SoshThemeSkeletonComponentTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
    }

    @Test func defaultSwitchComponentTokensProvider() throws {
        let provider = try #require(theme.switch as? SoshThemeSwitchComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
        #expect(provider.opacities is SoshThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultTagComponentTokensProvider() throws {
        let provider = try #require(theme.tag as? SoshThemeTagComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultInputTagComponentTokensProvider() throws {
        let provider = try #require(theme.inputTag as? SoshThemeInputTagComponentTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
    }

    @Test func defaultTextAreaButtonComponentTokensProvider() throws {
        let provider = try #require(theme.textArea as? SoshThemeTextAreaComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultTextInputComponentTokensProvider() throws {
        let provider = try #require(theme.textInput as? SoshThemeTextInputComponentTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultTypographyComponentTokensProvider() throws {
        let provider = try #require(theme.typography as? SoshThemeTypographyComponentTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
    }

    @Test func defaultAlertMessageComponentTokensProvider() throws {
        let provider = try #require(theme.alertMessage as? SoshThemeAlertMessageComponentTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is SoshThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultCategoricalTagComponentTokensProvider() throws {
        let provider = try #require(theme.categoricalTag as? SoshThemeCategoricalTagComponentTokensProvider)
        #expect(provider.colors is SoshThemeColorSemanticTokensProvider)
    }

    @Test func defaultToastComponentTokensProvider() throws {
        let provider = try #require(theme.toast as? SoshThemeToastComponentTokensProvider)
        #expect(provider.borders is SoshThemeBorderSemanticTokensProvider)
        #expect(provider.dimensions is SoshThemeDimensionSemanticTokensProvider)
        #expect(provider.sizes is SoshThemeSizeSemanticTokensProvider)
    }
}
