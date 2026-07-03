import SwiftUI

struct WritingProfileView: View {
    @EnvironmentObject private var settings: SettingsStore
    @State private var newPreference: String = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("These preferences are sent with every request, alongside the action-specific instruction.")
                .font(.caption)
                .foregroundStyle(.secondary)

            List {
                ForEach(settings.writingProfile.preferences.indices, id: \.self) { index in
                    TextField("Preference", text: binding(for: index))
                }
                .onDelete { offsets in
                    settings.writingProfile.preferences.remove(atOffsets: offsets)
                }
            }

            HStack {
                TextField("Add a preference…", text: $newPreference)
                    .onSubmit(addPreference)
                Button("Add", action: addPreference)
                    .disabled(newPreference.trimmingCharacters(in: .whitespaces).isEmpty)
            }

            Button("Restore Defaults") {
                settings.writingProfile = .default
            }
            .font(.caption)
        }
    }

    private func binding(for index: Int) -> Binding<String> {
        Binding(
            get: { settings.writingProfile.preferences[index] },
            set: { settings.writingProfile.preferences[index] = $0 }
        )
    }

    private func addPreference() {
        let trimmed = newPreference.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        settings.writingProfile.preferences.append(trimmed)
        newPreference = ""
    }
}
