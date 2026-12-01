/// **The icon names a reply may use, written once for every character.**
///
/// The table that turns one into a glyph lives in `lib/ui/chat_icons.dart`, which is the UI layer and is not imported
/// here -- this file has no Flutter dependency and should not grow one. So the names are stated here, the glyphs are
/// stated there, and a test fails if the two ever disagree. A prompt offering `:kitchen:` while the table has never
/// heard of it is a name that prints its own punctuation instead of an icon, with nothing anywhere to say why.
///
/// **Moved out of `elizabeth_prompt.dart` when the second character arrived.** The list describes what the interface
/// can draw, not who is speaking, so it belongs to neither of them; `elizabeth_prompt.dart` re-exports it, which is
/// why every existing import still resolves.
const List<String> replyIconNames = <String>[
  'wine', 'cocktail', 'bottle', 'beer', 'coffee', 'cup', 'glass', 'night',
  'water', 'ice', 'fire', 'leaf', 'grain', 'food', 'kitchen', 'cake',
  'money', 'paid', 'receipt', 'up', 'down', 'chart', 'bars', 'pie', 'insight',
  'scale', 'timer', 'clock', 'heat', 'bolt',
  'heart', 'star', 'done', 'warn', 'info', 'idea',
  'barcode', 'photo', 'book', 'science',
];
