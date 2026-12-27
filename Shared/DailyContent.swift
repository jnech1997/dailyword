import Foundation

struct Word {
    let text, partOfSpeech, definition, example: String
}

struct Quote {
    let text, author: String
}

/// Picks content from the calendar day, so the app and the widgets agree without shared storage.
struct DailyContent {
    let word: Word
    let quote: Quote

    init(date: Date, calendar: Calendar = .current) {
        let epoch = calendar.date(from: DateComponents(year: 2026, month: 1, day: 1))!
        let day = calendar.dateComponents([.day], from: epoch, to: calendar.startOfDay(for: date)).day!
        // Both files are already in mixed order. Each day takes the next line.
        word = Self.words[Self.wrap(day, Self.words.count)]
        quote = Self.quotes[Self.wrap(day, Self.quotes.count)]
    }

    static let words = rows("words", columns: 4).map {
        Word(text: $0[0], partOfSpeech: $0[1], definition: $0[2], example: $0[3])
    }
    static let quotes = rows("quotes", columns: 2).map { Quote(text: $0[0], author: $0[1]) }

    private static func wrap(_ n: Int, _ count: Int) -> Int {
        ((n % count) + count) % count
    }

    private static func rows(_ name: String, columns: Int) -> [[String]] {
        let url = Bundle.main.url(forResource: name, withExtension: "txt")!
        let text = try! String(contentsOf: url, encoding: .utf8)
        return text.split(separator: "\n").map { line in
            let fields = line.split(separator: "|").map(String.init)
            precondition(fields.count == columns, "Bad row in \(name).txt: \(line)")
            return fields
        }
    }
}
