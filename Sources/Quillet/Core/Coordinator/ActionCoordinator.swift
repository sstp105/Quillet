import Foundation

/// Orchestrates one writing action: clipboard → prompt → provider → clipboard.
@MainActor
final class ActionCoordinator: ObservableObject {
    @Published var inputText: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    private let clipboard = ClipboardService()
    private let settings: SettingsStore

    init(settings: SettingsStore) {
        self.settings = settings
    }

    /// Call when the popover appears: seed the input box from whatever is currently on the clipboard.
    func loadFromClipboard() {
        errorMessage = nil
        inputText = clipboard.readText() ?? ""
    }

    func run(_ action: WritingAction) async {
        // Skip whitespace-only input (e.g. nothing was selected).
        guard !inputText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }

        isLoading = true
        errorMessage = nil

        let systemPrompt = PromptBuilder.systemPrompt(for: action, profile: settings.writingProfile)
        let provider = ProviderFactory.makeProvider(for: settings.providerConfig.kind, settings: settings)

        do {
            let output = try await provider.generate(systemPrompt: systemPrompt, userPrompt: inputText)
            // Overwrites inputText so actions can be chained (e.g. grammar → polite).
            inputText = output
            clipboard.writeText(output)
        } catch {
            errorMessage = error.localizedDescription
        }

        isLoading = false
    }

    func copyToClipboard() {
        clipboard.writeText(inputText)
    }
}
