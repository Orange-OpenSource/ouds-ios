import OUDSSwiftUI
import SwiftUI

@main
struct OUDSTutorialSandboxApp: App {

    let myTheme = OrangeTheme(fontFamily: "Menlo", tuning: Tuning(hasRoundedAlerts: true, hasRoundedButtons: true, hasRoundedCardItems: true, hasRoundedInputs: true))

    var body: some Scene {
        WindowGroup {
            OUDSThemeableView(theme: myTheme) {
                ContentView()
            }
        }
    }
}
