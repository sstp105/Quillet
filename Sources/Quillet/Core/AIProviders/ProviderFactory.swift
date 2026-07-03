import Foundation

enum ProviderFactory {
    @MainActor
    static func makeProvider(for kind: AIProviderKind, settings: SettingsStore) -> AIProvider {
        let apiKey = settings.apiKey(for: kind) ?? ""
        switch kind {
        case .gemini:
            return GeminiProvider(apiKey: apiKey)
        }
    }
}
