import SwiftUI
import AppKit

@main
struct QuilletApp: App {
    @StateObject private var coordinator = ActionCoordinator(settings: .shared)

    init() {
        // Safety net for `swift run` (no app bundle / Info.plist yet).
        // The packaged .app sets LSUIElement in Info.plist for the same effect.
        NSApplication.shared.setActivationPolicy(.accessory)
    }

    var body: some Scene {
        MenuBarExtra("Quillet", systemImage: "pencil.and.outline") {
            ActionPopoverView()
                .environmentObject(SettingsStore.shared)
                .environmentObject(coordinator)
        }
        .menuBarExtraStyle(.window)

        Settings {
            SettingsView()
                .environmentObject(SettingsStore.shared)
        }
    }
}
