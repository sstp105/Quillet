import AppKit

/// Reads and writes the system pasteboard — the app's only text channel
/// until Accessibility-based capture ships.
struct ClipboardService {
    func readText() -> String? {
        NSPasteboard.general.string(forType: .string)
    }

    func writeText(_ text: String) {
        let pasteboard = NSPasteboard.general
        pasteboard.clearContents()
        pasteboard.setString(text, forType: .string)
    }
}
