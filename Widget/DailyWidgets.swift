import SwiftUI
import WidgetKit

struct DailyEntry: TimelineEntry {
    let date: Date
    var content: DailyContent { DailyContent(date: date) }
}

struct DailyProvider: TimelineProvider {
    func placeholder(in context: Context) -> DailyEntry { DailyEntry(date: .now) }

    func getSnapshot(in context: Context, completion: @escaping (DailyEntry) -> Void) {
        completion(DailyEntry(date: .now))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<DailyEntry>) -> Void) {
        let calendar = Calendar.current
        let midnight = calendar.startOfDay(for: .now)
        let entries = (0..<7).map {
            DailyEntry(date: calendar.date(byAdding: .day, value: $0, to: midnight)!)
        }
        completion(Timeline(entries: entries, policy: .atEnd))
    }
}

struct WordWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "WordWidget", provider: DailyProvider()) { entry in
            WordLockView(word: entry.content.word)
                .containerBackground(.clear, for: .widget)
        }
        .configurationDisplayName("Word of the Day")
        .description("A new English word each day.")
        .supportedFamilies([.accessoryRectangular])
    }
}

struct QuoteWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "QuoteWidget", provider: DailyProvider()) { entry in
            QuoteLockView(quote: entry.content.quote)
                .containerBackground(.clear, for: .widget)
        }
        .configurationDisplayName("Quote of the Day")
        .description("A short quote each day.")
        .supportedFamilies([.accessoryRectangular])
    }
}

@main
struct DailyWidgets: WidgetBundle {
    var body: some Widget {
        WordWidget()
        QuoteWidget()
    }
}
