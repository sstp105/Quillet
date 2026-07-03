import SwiftUI
import AppKit

struct ActionPopoverView: View {
    @EnvironmentObject private var coordinator: ActionCoordinator
    @Environment(\.openSettings) private var openSettings

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            TextEditor(text: $coordinator.inputText)
                .font(.footnote)
                .frame(height: 140)
                .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.secondary.opacity(0.3)))

            VStack(spacing: 6) {
                ForEach(WritingAction.allCases) { action in
                    ActionButton(title: action.title, isDisabled: coordinator.isLoading) {
                        Task { await coordinator.run(action) }
                    }
                }
            }

            if coordinator.isLoading {
                HStack {
                    ProgressView().controlSize(.small)
                    Text("Thinking…").foregroundStyle(.secondary)
                }
            }

            if let errorMessage = coordinator.errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundStyle(.red)
                    .fixedSize(horizontal: false, vertical: true)
            }

            Button {
                coordinator.copyToClipboard()
            } label: {
                Label("Copy", systemImage: "doc.on.doc")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)

            Text("Results are copied to the clipboard automatically after each action — use Copy if you need it again.")
                .font(.caption2)
                .foregroundStyle(.secondary)

            Divider()

            HStack {
                Button("Settings") {
                    // Accessory apps don't auto-foreground an existing window; without
                    // this, a second click on "Settings" appears to do nothing.
                    NSApp.activate(ignoringOtherApps: true)
                    openSettings()
                }
                .buttonStyle(.plain)

                Spacer()

                Button("Quit") { NSApplication.shared.terminate(nil) }
                    .buttonStyle(.plain)
            }
            .font(.caption)
        }
        .padding(12)
        .frame(width: 300)
        .onAppear { coordinator.loadFromClipboard() }
    }
}
