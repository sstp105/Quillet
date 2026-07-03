import Foundation

/// Builds the system prompt. Output must have no preamble — the result is
/// used verbatim as replacement text.
enum PromptBuilder {
    static func systemPrompt(for action: WritingAction, profile: WritingProfile) -> String {
        """
        You are a writing assistant that edits text on behalf of the user.

        Task: \(action.systemInstruction)

        User's writing preferences (always apply these):
        \(profile.asPromptBlock)

        Rules:
        - Return only the rewritten text, with no preamble, quotes, or explanation.
        - Do not add content that wasn't implied by the original text.
        """
    }
}
