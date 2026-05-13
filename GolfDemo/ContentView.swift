import SwiftUI
import NotifiableKit

struct ContentView: View {
    var body: some View {
        NavigationStack {
            Form {
                Section("Kit") {
                    LabeledContent("APNs env") {
                        Text(NotifiableRemote.apnsEnvironment.rawValue)
                            .monospaced()
                            .foregroundStyle(.secondary)
                    }
                    LabeledContent("Default base URL") {
                        Text(NotifiableRemote.defaultBaseURL.absoluteString)
                            .font(.footnote.monospaced())
                            .foregroundStyle(.secondary)
                            .lineLimit(1)
                            .truncationMode(.middle)
                    }
                }
                Section {
                    Text("Scaffold only — add tournament data, candidate generator, location, and UI from here.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                } header: {
                    Text("Next")
                }
            }
            .navigationTitle("Golf Demo")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
