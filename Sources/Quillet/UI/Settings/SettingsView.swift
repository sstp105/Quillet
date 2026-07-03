import SwiftUI

struct SettingsView: View {
    var body: some View {
        TabView {
            ProviderSettingsView()
                .tabItem { Label("AI Provider", systemImage: "brain") }

            WritingProfileView()
                .tabItem { Label("Writing Profile", systemImage: "pencil") }

            GeneralSettingsView()
                .tabItem { Label("General", systemImage: "gearshape") }
        }
        .padding(20)
        .frame(width: 420, height: 340)
    }
}
