import SwiftUI

@main
struct DailyWordApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}

struct ContentView: View {
    @Environment(\.scenePhase) private var scenePhase
    @State private var today = Date()

    var body: some View {
        let content = DailyContent(date: today)
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(today, format: .dateTime.weekday(.wide).month(.wide).day())
                    .foregroundStyle(.secondary)
                VStack(alignment: .leading, spacing: 4) {
                    Text(content.word.text)
                        .font(.system(.largeTitle, design: .serif, weight: .bold))
                    Text(content.word.partOfSpeech)
                        .italic()
                        .foregroundStyle(.secondary)
                }
                Text(content.word.definition).font(.title3)
                Text(content.word.example).foregroundStyle(.secondary)
                Divider().padding(.vertical, 8)
                Text(content.quote.text).font(.system(.title3, design: .serif))
                Text("– \(content.quote.author)").foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(24)
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active { today = Date() }
        }
        .onReceive(NotificationCenter.default.publisher(for: .NSCalendarDayChanged)
            .receive(on: RunLoop.main)) { _ in today = Date() }
    }
}
