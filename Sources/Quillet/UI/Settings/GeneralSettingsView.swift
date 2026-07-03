import SwiftUI
import ServiceManagement

struct GeneralSettingsView: View {
    @EnvironmentObject private var settings: SettingsStore
    @State private var errorMessage: String?

    var body: some View {
        Form {
            Toggle("Launch at Login", isOn: launchAtLoginBinding)

            if let errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundStyle(.red)
            }

            Text("Text is read from and written back to the clipboard: select text, copy it (⌘C), open the popover, pick an action, then paste (⌘V) the result.")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .onAppear {
            // Requires a stable install location; no-ops when run from Xcode's
            // DerivedData during development.
            settings.launchAtLogin = SMAppService.mainApp.status == .enabled
        }
    }

    private var launchAtLoginBinding: Binding<Bool> {
        Binding(
            get: { settings.launchAtLogin },
            set: { newValue in
                do {
                    if newValue {
                        try SMAppService.mainApp.register()
                    } else {
                        try SMAppService.mainApp.unregister()
                    }
                    settings.launchAtLogin = newValue
                    errorMessage = nil
                } catch {
                    errorMessage = error.localizedDescription
                }
            }
        )
    }
}
