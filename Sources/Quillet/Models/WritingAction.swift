import Foundation

enum WritingAction: String, CaseIterable, Identifiable, Codable {
    case fixGrammar
    case rewriteShorter
    case morePolite
    case moreCasual
    case translateChineseToEnglish

    var id: String { rawValue }

    var title: String {
        switch self {
        case .fixGrammar: return "Fix Grammar"
        case .rewriteShorter: return "Rewrite Shorter"
        case .morePolite: return "More Polite"
        case .moreCasual: return "More Casual"
        case .translateChineseToEnglish: return "Translate Chinese → English"
        }
    }

    var systemInstruction: String {
        switch self {
        case .fixGrammar:
            return "Fix grammar, spelling, and punctuation mistakes in the text. Do not change the meaning, tone, or wording beyond what's needed to correct errors."
        case .rewriteShorter:
            return "Rewrite the text to be noticeably shorter and more concise, while preserving the original meaning and intent."
        case .morePolite:
            return "Rewrite the text to sound more polite and considerate, while preserving the original meaning and intent."
        case .moreCasual:
            return "Rewrite the text to sound more casual and relaxed, while preserving the original meaning and intent."
        case .translateChineseToEnglish:
            return "Translate the text from Chinese to natural, fluent English."
        }
    }
}
