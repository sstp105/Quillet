import Foundation

/// Calls the Gemini `generateContent` REST API directly over `URLSession`.
final class GeminiProvider: AIProvider {
    private let apiKey: String
    private let model: String
    private let session: URLSession

    init(apiKey: String, model: String = "gemini-2.5-flash", session: URLSession = .shared) {
        self.apiKey = apiKey
        self.model = model
        self.session = session
    }

    func generate(systemPrompt: String, userPrompt: String) async throws -> String {
        guard !apiKey.isEmpty else { throw AIProviderError.missingAPIKey }

        var url = URL(string: "https://generativelanguage.googleapis.com/v1beta/models/\(model):generateContent")!
        url.append(queryItems: [URLQueryItem(name: "key", value: apiKey)])

        let body = GenerateContentRequest(
            systemInstruction: .init(parts: [.init(text: systemPrompt)]),
            contents: [.init(parts: [.init(text: userPrompt)])]
        )

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try JSONEncoder().encode(body)

        let (data, response) = try await session.data(for: request)

        guard let http = response as? HTTPURLResponse else {
            throw AIProviderError.invalidResponse
        }
        guard (200..<300).contains(http.statusCode) else {
            let message = String(data: data, encoding: .utf8) ?? "HTTP \(http.statusCode)"
            throw AIProviderError.requestFailed(message)
        }

        let decoded = try JSONDecoder().decode(GenerateContentResponse.self, from: data)
        // Empty `candidates` can mean a malformed response or a safety-filtered result.
        guard let text = decoded.candidates?.first?.content.parts.first?.text else {
            throw AIProviderError.invalidResponse
        }
        return text.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    func testConnection() async throws {
        _ = try await generate(
            systemPrompt: "You are a connectivity check. Reply with exactly: OK",
            userPrompt: "ping"
        )
    }
}

// MARK: - Wire format

private struct GenerateContentRequest: Encodable {
    struct SystemInstruction: Encodable {
        let parts: [Part]
    }
    struct Content: Encodable {
        let parts: [Part]
    }
    struct Part: Encodable {
        let text: String
    }

    let systemInstruction: SystemInstruction
    let contents: [Content]
}

private struct GenerateContentResponse: Decodable {
    struct Candidate: Decodable {
        let content: Content
    }
    struct Content: Decodable {
        let parts: [Part]
    }
    struct Part: Decodable {
        let text: String?
    }

    let candidates: [Candidate]?
}
