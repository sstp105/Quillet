import Foundation
import Combine

/// Persists and exposes user-configurable app state.
@MainActor
final class SettingsStore: ObservableObject {
    static let shared = SettingsStore()

    @Published var writingProfile: WritingProfile {
        didSet { persist(writingProfile, forKey: Keys.writingProfile) }
    }

    @Published var providerConfig: ProviderConfig {
        didSet { persist(providerConfig, forKey: Keys.providerConfig) }
    }

    @Published var launchAtLogin: Bool = false

    // Not Keychain: ad-hoc signing changes on every rebuild, which would
    // re-prompt for the login password each time.
    private var apiKeys: [String: String]

    private enum Keys {
        static let writingProfile = "writingProfile"
        static let providerConfig = "providerConfig"
        static let apiKeys = "apiKeys"
    }

    private init() {
        writingProfile = Self.load(WritingProfile.self, forKey: Keys.writingProfile) ?? .default
        providerConfig = Self.load(ProviderConfig.self, forKey: Keys.providerConfig) ?? ProviderConfig()
        apiKeys = Self.load([String: String].self, forKey: Keys.apiKeys) ?? [:]
    }

    func apiKey(for provider: AIProviderKind) -> String? {
        apiKeys[provider.rawValue]
    }

    func setAPIKey(_ key: String, for provider: AIProviderKind) {
        apiKeys[provider.rawValue] = key
        persist(apiKeys, forKey: Keys.apiKeys)
    }

    private func persist<T: Encodable>(_ value: T, forKey key: String) {
        guard let data = try? JSONEncoder().encode(value) else { return }
        UserDefaults.standard.set(data, forKey: key)
    }

    private static func load<T: Decodable>(_ type: T.Type, forKey key: String) -> T? {
        guard let data = UserDefaults.standard.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(T.self, from: data)
    }
}
