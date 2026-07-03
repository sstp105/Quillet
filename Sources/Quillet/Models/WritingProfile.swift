import Foundation

struct WritingProfile: Codable, Equatable {
    var preferences: [String]

    static let `default` = WritingProfile(preferences: [
        "Preserve my writing style",
        "Keep my tone",
        "Keep wording as close as possible to the original",
        "Avoid em dashes",
        "Avoid unnecessary punctuation changes",
        "Don't over-formalize",
        "Suitable for Slack and work emails",
        "Keep responses concise",
        "Don't make the writing sound obviously AI-generated"
    ])

    /// Rendered verbatim into the system prompt — hence plain imperative text.
    var asPromptBlock: String {
        preferences.map { "- \($0)" }.joined(separator: "\n")
    }
}
