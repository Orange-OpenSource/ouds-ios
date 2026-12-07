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

@testable import OUDSThemesContract
@testable import OUDSThemesOrangeCompact
import Testing

/// Check if the theme has the default configuration and okens providers with the expected types.
struct OrangeCompactThemeTests {

    private var theme: OrangeCompactTheme

    init() {
        theme = OrangeCompactTheme()
    }

    // MARK: - Tests - Misc.

    @Test func themeName() throws {
        #expect(theme.name == "Orange Compact")
    }

    // MARK: - Tests - Theme tuning

    @Test func defaultTuningOfOrangeCompactTheme() throws {
        let tuning = theme.tuning
        #expect(tuning == Tuning.OrangeFrance)
    }

    // MARK: - Tests - Semantic tokens providers

    @Test func defaultBorderSemanticTokensProvider() throws {
        #expect(theme.borders is OrangeCompactThemeBorderSemanticTokensProvider)
    }

    @Test func defaultColorSemanticTokensProvider() throws {
        #expect(theme.colors is OrangeCompactThemeColorSemanticTokensProvider)
    }

    @Test func defaultColorModeSemanticTokensProvider() throws {
        let provider = try #require(theme.colorModes as? OrangeCompactThemeColorModeSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
    }

    @Test func defaultColorChartsSemanticTokensProvider() throws {
        #expect(theme.colorsCharts is OrangeCompactThemeColorChartSemanticTokensProvider)
    }

    @Test func defaultColorDecorativeSemanticTokensProvider() throws {
        #expect(theme.colorsDecorative is OrangeCompactThemeColorDecorativeSemanticTokensProvider)
    }

    @Test func defaultEffectSemanticTokensProvider() throws {
        #expect(theme.effects is OrangeCompactThemeEffectSemanticTokensProvider)
    }

    @Test func defaultElevationSemanticTokensProvider() throws {
        #expect(theme.elevations is OrangeCompactThemeElevationSemanticTokensProvider)
    }

    @Test func defaultFontSemanticTokensProvider() throws {
        #expect(theme.fonts is OrangeCompactThemeFontSemanticTokensProvider)
    }

    @Test func defaultGridSemanticTokensProvider() throws {
        #expect(theme.grids is OrangeCompactThemeGridSemanticTokensProvider)
    }

    @Test func defaultOpacitySemanticTokensProvider() throws {
        #expect(theme.opacities is OrangeCompactThemeOpacitySemanticTokensProvider)
    }

    @Test func defaultDimensionSemanticTokensProvider() throws {
        #expect(theme.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSizeSemanticTokensProvider() throws {
        let provider = try #require(theme.sizes as? OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSpaceSemanticTokensProvider() throws {
        let provider = try #require(theme.spaces as? OrangeCompactThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    // MARK: - Tests - Component tokens providers

    @Test func defaultAccordionComponentTokensProvider() throws {
        let provider = try #require(theme.accordion as? OrangeCompactThemeAccordionComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultAlertComponentTokensProvider() throws {
        let provider = try #require(theme.alert as? OrangeCompactThemeAlertComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultBadgeComponentTokensProvider() throws {
        let provider = try #require(theme.badge as? OrangeCompactThemeBadgeComponentTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultBarComponentTokensProvider() throws {
        let provider = try #require(theme.bar as? OrangeCompactThemeBarComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
        #expect(provider.opacities is OrangeCompactThemeOpacitySemanticTokensProvider)
        #expect(provider.effects is OrangeCompactThemeEffectSemanticTokensProvider)
    }

    @Test func defaultBulletListComponentTokensProvider() throws {
        let provider = try #require(theme.bulletList as? OrangeCompactThemeBulletListComponentTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultButtonComponentTokensProvider() throws {
        let provider = try #require(theme.button as? OrangeCompactThemeButtonComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultCardComponentTokensProvider() throws {
        let provider = try #require(theme.card as? OrangeCompactThemeCardComponentTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
    }

    @Test func defaultCheckboxComponentTokensProvider() throws {
        let provider = try #require(theme.checkbox as? OrangeCompactThemeCheckboxComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
    }

    @Test func defaultChipComponentTokensProvider() throws {
        let provider = try #require(theme.chip as? OrangeCompactThemeChipComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultContainedTabsComponentTokensProvider() throws {
        let provider = try #require(theme.containedTabs as? OrangeCompactThemeContainedTabsComponentTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
        #expect(provider.opacities is OrangeCompactThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
        #expect(provider.elevations is OrangeCompactThemeElevationSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultDividerComponentTokensProvider() throws {
        let provider = try #require(theme.divider as? OrangeCompactThemeDividerComponentTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
    }

    @Test func defaultIconComponentTokensProvider() throws {
        let provider = try #require(theme.icon as? OrangeCompactThemeIconComponentTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
    }

    @Test func defaultLineTabsComponentTokensProvider() throws {
        let provider = try #require(theme.lineTabs as? OrangeCompactThemeLineTabsComponentTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
        #expect(provider.opacities is OrangeCompactThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultLinkComponentTokensProvider() throws {
        let provider = try #require(theme.link as? OrangeCompactThemeLinkComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultPinCodeInputComponentTokensProvider() throws {
        let provider = try #require(theme.pinCodeInput as? OrangeCompactThemePinCodeInputComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultProgressIndicatorComponentTokensProvider() throws {
        let provider = try #require(theme.progressIndicator as? OrangeCompactThemeProgressIndicatorComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultQuantityInputComponentTokensProvider() throws {
        let provider = try #require(theme.quantityInput as? OrangeCompactThemeQuantityInputComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultRadioButtonComponentTokensProvider() throws {
        let provider = try #require(theme.radioButton as? OrangeCompactThemeRadioButtonComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
    }

    @Test func defaultSelectInputComponentTokensProvider() throws {
        let provider = try #require(theme.selectInput as? OrangeCompactThemeSelectInputComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultSkeletonComponentTokensProvider() throws {
        let provider = try #require(theme.skeleton as? OrangeCompactThemeSkeletonComponentTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
    }

    @Test func defaultSwitchComponentTokensProvider() throws {
        let provider = try #require(theme.switch as? OrangeCompactThemeSwitchComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
        #expect(provider.opacities is OrangeCompactThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultTagComponentTokensProvider() throws {
        let provider = try #require(theme.tag as? OrangeCompactThemeTagComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultInputTagComponentTokensProvider() throws {
        let provider = try #require(theme.inputTag as? OrangeCompactThemeInputTagComponentTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
    }

    @Test func defaultTextAreaButtonComponentTokensProvider() throws {
        let provider = try #require(theme.textArea as? OrangeCompactThemeTextAreaComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultTextInputComponentTokensProvider() throws {
        let provider = try #require(theme.textInput as? OrangeCompactThemeTextInputComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultTypographyComponentTokensProvider() throws {
        let provider = try #require(theme.typography as? OrangeCompactThemeTypographyComponentTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
    }

    @Test func defaultAlertMessageComponentTokensProvider() throws {
        let provider = try #require(theme.alertMessage as? OrangeCompactThemeAlertMessageComponentTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
    }

    @Test func defaultCategoricalTagComponentTokensProvider() throws {
        let provider = try #require(theme.categoricalTag as? OrangeCompactThemeCategoricalTagComponentTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
    }

    @Test func defaultListItemComponentTokensProvider() throws {
        let provider = try #require(theme.listItem as? OrangeCompactThemeListItemComponentTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.colors is OrangeCompactThemeColorSemanticTokensProvider)
        #expect(provider.spaces is OrangeCompactThemeSpaceSemanticTokensProvider)
        #expect(provider.opacities is OrangeCompactThemeOpacitySemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
    }

    @Test func defaultToastComponentTokensProvider() throws {
        let provider = try #require(theme.toast as? OrangeCompactThemeToastComponentTokensProvider)
        #expect(provider.borders is OrangeCompactThemeBorderSemanticTokensProvider)
        #expect(provider.dimensions is OrangeCompactThemeDimensionSemanticTokensProvider)
        #expect(provider.sizes is OrangeCompactThemeSizeSemanticTokensProvider)
    }
}
