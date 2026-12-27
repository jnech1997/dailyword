import SwiftUI

// Fixed font sizes: the Lock Screen slot is about 160 x 72 pt and does not grow with Dynamic Type.

struct WordLockView: View {
    let word: Word

    var body: some View {
        VStack(alignment: .leading, spacing: 1) {
            Text(word.text)
                .font(.system(size: 17, weight: .bold, design: .serif))
                .lineLimit(1)
            Text(word.definition)
                .font(.system(size: 13))
                .lineLimit(2)
        }
        .minimumScaleFactor(0.8)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }
}

struct QuoteLockView: View {
    let quote: Quote

    var body: some View {
        VStack(alignment: .leading, spacing: 1) {
            Text(quote.text)
                .font(.system(size: 13, design: .serif))
                .lineLimit(3)
                .minimumScaleFactor(0.75)
            Text("– \(quote.author)")
                .font(.system(size: 11))
                .lineLimit(1)
                .opacity(0.7)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
    }
}
