import 'package:flutter/material.dart';

import '../services/database_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  String? _answer;
  bool _loading = false;

  Future<void> _ask() async {
    final question = _controller.text.trim();
    if (question.isEmpty) return;

    setState(() {
      _loading = true;
      _answer = null;
    });

    final docs = await DatabaseService.instance.searchDocuments(question);

    if (!mounted) return;
    setState(() {
      _loading = false;
      if (docs.isEmpty) {
        _answer = 'Ich habe dazu noch kein gespeichertes Dokument gefunden.';
      } else {
        final top = docs.take(3).map((doc) => '- ${doc.title}: ${doc.ocrText.split('\n').take(4).join(' ')}').join('\n\n');
        _answer = 'Gefundene relevante Dokumente:\n\n$top\n\nNächster Schritt: Diese Treffer an eine KI senden und daraus eine natürliche Antwort formulieren.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Frag dein Gedächtnis')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'z. B. Wo ist meine Samsung Rechnung?',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _ask(),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _loading ? null : _ask,
              icon: const Icon(Icons.send),
              label: const Text('Fragen'),
            ),
            const SizedBox(height: 24),
            if (_loading) const CircularProgressIndicator(),
            if (_answer != null)
              Expanded(
                child: SingleChildScrollView(
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: SelectableText(_answer!),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
