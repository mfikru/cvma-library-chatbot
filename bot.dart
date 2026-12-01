import 'library_data.dart';

class BotReply {
  final String text;
  final List<Book> books;
  final List<String> suggestions;
  const BotReply(this.text, {this.books = const [], this.suggestions = const []});
}

const _defaultSuggestions = ['Opening hours', 'How do I borrow?', 'How many can I borrow?', 'Find a book', 'Contact'];

/// Simple rule-based assistant that works offline.
/// To use a real AI model later, call your own backend from [reply] instead
/// (never put an API key inside the app).
class LibraryBot {
  final List<Book> catalog;
  LibraryBot({this.catalog = sampleCatalog});

  BotReply welcome() => const BotReply(
        'Hello! I\'m the CVMA Library assistant. I can help you find books, check availability, '
        'and answer questions about hours and borrowing.',
        suggestions: _defaultSuggestions,
      );

  BotReply reply(String input) {
    final q = input.toLowerCase().trim();
    if (q.isEmpty) return welcome();

    if (RegExp(r'\b(hello|hi|hey|selam|akkam|good morning|good afternoon)\b').hasMatch(q)) return welcome();
    if (_has(q, ['department', 'faculty units', 'center'])) {
      return const BotReply(LibraryInfo.departments, suggestions: _defaultSuggestions);
    }
    if (_has(q, ['about the college', 'about cvma', 'history', 'about aau', 'about the library'])) {
      return const BotReply(LibraryInfo.about, suggestions: _defaultSuggestions);
    }
    if (_has(q, ['hour', 'open', 'close', 'time', 'schedule'])) {
      return const BotReply('Library hours:\n${LibraryInfo.hours}', suggestions: _defaultSuggestions);
    }
    if (_has(q, ['renew', 'extend'])) {
      return const BotReply(LibraryInfo.renewal, suggestions: _defaultSuggestions);
    }
    if (_has(q, ['lost', 'lose', 'damage'])) {
      return const BotReply(LibraryInfo.lost, suggestions: _defaultSuggestions);
    }
    if (_has(q, ['fine', 'late', 'overdue', 'penalty'])) {
      return const BotReply(LibraryInfo.fines, suggestions: _defaultSuggestions);
    }
    if (_has(q, ['reserve', 'overnight', 'photocopy', 'reference'])) {
      return const BotReply(LibraryInfo.reserve, suggestions: _defaultSuggestions);
    }
    if (_has(q, ['how many', 'limit', 'pocket', 'category', 'staff', 'postgraduate', 'undergraduate', 'student', 'maximum', 'how long', 'loan period'])) {
      return const BotReply(LibraryInfo.limits, suggestions: ['How do I borrow?', 'Renew a book', 'Fines']);
    }
    if (_has(q, ['borrow', 'lend', 'loan', 'return', 'checkout', 'check out', 'id card', 'requirement'])) {
      return const BotReply(LibraryInfo.borrowing, suggestions: ['How many can I borrow?', 'Renew a book', 'Fines', 'Find a book']);
    }
    if (_has(q, ['journal', 'e-book', 'ebook', 'online', 'database', 'hinari', 'agora'])) {
      return const BotReply(LibraryInfo.eResources, suggestions: _defaultSuggestions);
    }
    if (_has(q, ['contact', 'phone', 'email', 'librarian', 'location', 'address', 'located'])) {
      return const BotReply(LibraryInfo.contact, suggestions: _defaultSuggestions);
    }
    if (_has(q, ['thank'])) {
      return const BotReply('You\'re welcome! Ask me anything else about the library.', suggestions: _defaultSuggestions);
    }

    // Anything else: try to find books.
    final results = search(q);
    if (results.isNotEmpty) {
      final available = results.where((b) => b.copiesAvailable > 0).length;
      return BotReply(
        'I found ${results.length} book${results.length == 1 ? '' : 's'}, $available available now.',
        books: results,
        suggestions: const ['Find another book', 'How do I borrow?'],
      );
    }
    if (_has(q, ['book', 'find', 'search', 'looking for', 'available'])) {
      return const BotReply(
        'Tell me a title, author, or subject, for example "anatomy" or "soil management".',
        suggestions: ['Parasitology', 'Animal nutrition', 'Pathology'],
      );
    }
    return const BotReply(
      'I couldn\'t find a match. Try a book title, author, or subject, or ask about hours and borrowing.',
      suggestions: _defaultSuggestions,
    );
  }

  List<Book> search(String query) {
    const stop = {'the', 'a', 'an', 'of', 'for', 'on', 'in', 'and', 'book', 'books', 'find',
        'search', 'looking', 'is', 'are', 'there', 'any', 'do', 'you', 'have', 'i', 'need', 'want', 'about', 'to', 'me'};
    final terms = query
        .replaceAll(RegExp(r'[^a-z0-9\s\-]'), ' ')
        .split(RegExp(r'\s+'))
        .where((t) => t.length > 2 && !stop.contains(t))
        .toList();
    if (terms.isEmpty) return [];

    final scored = <MapEntry<Book, int>>[];
    for (final b in catalog) {
      final hay = '${b.title} ${b.author} ${b.subject} ${b.keywords.join(' ')}'.toLowerCase();
      final score = terms.where(hay.contains).length;
      if (score > 0) scored.add(MapEntry(b, score));
    }
    scored.sort((a, b) => b.value.compareTo(a.value));
    return scored.map((e) => e.key).take(5).toList();
  }

  bool _has(String q, List<String> words) => words.any(q.contains);
}
