import SwiftUI

@main
struct ReelHouseTVApp: App {
    @StateObject private var appModel = AppModel()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appModel)
                .preferredColorScheme(Self.debugColorScheme)
        }
    }

    // `-debugAppearance light|dark`: force an appearance, since the tvOS simulator has no
    // appearance switch (`simctl ui appearance` is unsupported for it).
    #if DEBUG
    private static let debugColorScheme: ColorScheme? = switch UserDefaults.standard.string(forKey: "debugAppearance") {
    case "light": .light
    case "dark": .dark
    default: nil
    }
    #else
    private static let debugColorScheme: ColorScheme? = nil
    #endif
}
