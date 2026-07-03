import Foundation

enum AIProviderError: LocalizedError {
    case missingAPIKey
    case requestFailed(String)
    case invalidResponse

    var errorDescription: String? {
        switch self {
        case .missingAPIKey:
            return "No API key configured for this provider. Add one in Settings."
        case .requestFailed(let message):
            return "Request failed: \(message)"
        case .invalidResponse:
            return "Received an unexpected response from the provider."
        }
    }
}

/// A stateless text-in, text-out boundary to a specific LLM API.
protocol AIProvider {
    /// Sends a system + user prompt and returns the generated text.
    func generate(systemPrompt: String, userPrompt: String) async throws -> String

    /// Performs a minimal round-trip call to verify the API key/config works.
    func testConnection() async throws
}
