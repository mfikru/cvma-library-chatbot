import 'dart:async';
import 'package:flutter/material.dart';
import 'bot.dart';
import 'library_data.dart';

class _Message {
  final String text;
  final bool fromUser;
  final List<Book> books;
  _Message(this.text, {this.fromUser = false, this.books = const []});
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _bot = LibraryBot();
  final _controller = TextEditingController();
  final _scroll = ScrollController();
  final _messages = <_Message>[];
  List<String> _suggestions = [];
  bool _typing = false;

  @override
  void initState() {
    super.initState();
    final w = _bot.welcome();
    _messages.add(_Message(w.text));
    _suggestions = w.suggestions;
  }

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send(String text) {
    final t = text.trim();
    if (t.isEmpty || _typing) return;
    _controller.clear();
    setState(() {
      _messages.add(_Message(t, fromUser: true));
      _suggestions = [];
      _typing = true;
    });
    _scrollDown();
    Timer(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      final r = _bot.reply(t);
      setState(() {
        _messages.add(_Message(r.text, books: r.books));
        _suggestions = r.suggestions;
        _typing = false;
      });
      _scrollDown();
    });
  }

  void _scrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(_scroll.position.maxScrollExtent + 120,
            duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: cs.primary,
        foregroundColor: Colors.white,
        title: const Text('CVMA Library'),
        actions: [
          IconButton(
            tooltip: 'Start over',
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() {
              final w = _bot.welcome();
              _messages
                ..clear()
                ..add(_Message(w.text));
              _suggestions = w.suggestions;
              _typing = false;
            }),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scroll,
                padding: const EdgeInsets.all(12),
                itemCount: _messages.length + (_typing ? 1 : 0),
                itemBuilder: (context, i) {
                  if (i == _messages.length) return const _Bubble(text: 'Typing…', fromUser: false);
                  final m = _messages[i];
                  return Column(
                    crossAxisAlignment: m.fromUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                    children: [
                      _Bubble(text: m.text, fromUser: m.fromUser),
                      for (final b in m.books) _BookCard(book: b),
                    ],
                  );
                },
              ),
            ),
            if (_suggestions.isNotEmpty)
              SizedBox(
                height: 48,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    for (final s in _suggestions)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ActionChip(label: Text(s), onPressed: () => _send(s)),
                      ),
                  ],
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.send,
                      onSubmitted: _send,
                      decoration: InputDecoration(
                        hintText: 'Ask about a book or the library',
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    tooltip: 'Send',
                    onPressed: () => _send(_controller.text),
                    icon: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  final String text;
  final bool fromUser;
  const _Bubble({required this.text, required this.fromUser});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Align(
      alignment: fromUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
        decoration: BoxDecoration(
          color: fromUser ? cs.primary : Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(text, style: TextStyle(color: fromUser ? Colors.white : const Color(0xFF14211B), height: 1.35)),
      ),
    );
  }
}

class _BookCard extends StatelessWidget {
  final Book book;
  const _BookCard({required this.book});

  @override
  Widget build(BuildContext context) {
    final ok = book.copiesAvailable > 0;
    return Container(
      width: MediaQuery.of(context).size.width * 0.8,
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: ok ? const Color(0xFF2E8B57) : const Color(0xFFB5472F), width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(book.title, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 2),
          Text('${book.author} · ${book.subject}', style: const TextStyle(fontSize: 13)),
          const SizedBox(height: 6),
          Text(
            ok
                ? '${book.copiesAvailable} cop${book.copiesAvailable == 1 ? 'y' : 'ies'} available · Shelf ${book.shelf}'
                : 'All copies checked out · Shelf ${book.shelf}',
            style: TextStyle(fontSize: 13, color: ok ? const Color(0xFF2E8B57) : const Color(0xFFB5472F)),
          ),
        ],
      ),
    );
  }
}
