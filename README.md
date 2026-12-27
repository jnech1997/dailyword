# Daily Word

An iPhone app (iOS 17) with two Lock Screen widgets: a new English word and a short quote each day. Built with SwiftUI and WidgetKit. It works offline and has no dependencies.

## Features

- **Word of the Day** widget: the word and its definition.
- **Quote of the Day** widget: the quote and its author.
- **App**: today's word with its part of speech, definition, and an example sentence, plus today's quote.

## How it works

- **No shared storage.** The app and the widgets each calculate the day's content from the calendar date, so they always agree. There is no App Group, server, or network request.
- **One line per day.** `words.txt` and `quotes.txt` have 365 lines each. Each day takes the next line, and the list starts again after the last one.
- **Few widget refreshes.** Each widget gives iOS a timeline of seven days, with one entry for each midnight.

## Install on your iPhone

1. Make `Config/Local.xcconfig` with one line: `DEVELOPMENT_TEAM = YOURTEAMID`. Git ignores this file.
2. Open `DailyWord.xcodeproj`.
3. Change the bundle identifier of both targets to your own. The widget's identifier must start with the app's identifier.
4. Connect the iPhone. On the iPhone, turn on Settings > Privacy & Security > Developer Mode.
5. Select your iPhone in Xcode. Press Cmd-R.
6. Touch and hold the Lock Screen, then tap Customize. Add the Daily Word widgets below the clock.

With a free Apple account, the app stops after 7 days. Press Cmd-R again to renew it.

To run it in the simulator, you can skip steps 1, 3, and 4.

## Change the content

Edit the files in `Shared/`. Put one item on each line, with fields separated by `|`:

```
words.txt    word|part of speech|definition|example
quotes.txt   quote|author
```

Do not use `|` inside a field. The app stops at launch if a line has the wrong number of fields.

## Code

| Path | Contents |
|---|---|
| `App/` | The app screen and icon |
| `Widget/` | The two widgets and their timeline |
| `Shared/` | Daily content, Lock Screen views, and the word and quote lists |
| `Config/` | Signing settings and the widget's `Info.plist` |
