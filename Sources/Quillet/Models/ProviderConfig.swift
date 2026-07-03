import Foundation

enum AIProviderKind: String, CaseIterable, Identifiable, Codable {
    case gemini

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .gemini: return "Google Gemini"
        }
    }
}

struct ProviderConfig: Codable, Equatable {
    var kind: AIProviderKind = .gemini
}
