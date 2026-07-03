import SwiftUI

struct ProviderSettingsView: View {
    @EnvironmentObject private var settings: SettingsStore

    @State private var apiKeyInput: String = ""
    @State private var testStatus: TestStatus = .idle

    private enum TestStatus: Equatable {
        case idle
        case testing
        case success
        case failure(String)
    }

    var body: some View {
        Form {
            Picker("Provider", selection: $settings.providerConfig.kind) {
                ForEach(AIProviderKind.allCases) { kind in
                    Text(kind.displayName).tag(kind)
                }
            }

            SecureField("API Key", text: $apiKeyInput)
                .onSubmit { saveKey() }

            HStack {
                Button("Save Key") { saveKey() }
                Button("Test Connection") { testConnection() }
                    .disabled(testStatus == .testing)
            }

            statusView
        }
        .onAppear(perform: loadAPIKeyInput)
        .onChange(of: settings.providerConfig.kind) { _ in
            loadAPIKeyInput()
            testStatus = .idle
        }
    }

    private func loadAPIKeyInput() {
        apiKeyInput = settings.apiKey(for: settings.providerConfig.kind) ?? ""
    }

    @ViewBuilder
    private var statusView: some View {
        switch testStatus {
        case .idle:
            EmptyView()
        case .testing:
            HStack { ProgressView().controlSize(.small); Text("Testing…") }
        case .success:
            Label("Connected", systemImage: "checkmark.circle.fill").foregroundStyle(.green)
        case .failure(let message):
            Text(message).foregroundStyle(.red).font(.caption)
        }
    }

    private func saveKey() {
        settings.setAPIKey(apiKeyInput, for: settings.providerConfig.kind)
    }

    private func testConnection() {
        saveKey()
        testStatus = .testing
        let provider = ProviderFactory.makeProvider(for: settings.providerConfig.kind, settings: settings)
        Task {
            do {
                try await provider.testConnection()
                testStatus = .success
            } catch {
                testStatus = .failure(error.localizedDescription)
            }
        }
    }
}
