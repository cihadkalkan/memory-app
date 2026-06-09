import 'dart:io';

import 'package:flutter/material.dart';

import '../models/document.dart';

class DocumentDetailScreen extends StatelessWidget {
  final MemoryDocument document;

  const DocumentDetailScreen({super.key, required this.document});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(document.title ?? 'Dokument')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              File(document.imagePath),
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox(
                height: 180,
                child: Center(child: Text('Bild konnte nicht geladen werden')),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Erkannte Daten', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text('Firma: ${document.company ?? '-'}'),
                  Text('Betrag: ${document.amount ?? '-'}'),
                  Text('Typ: ${document.documentType ?? '-'}'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('OCR-Text', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SelectableText(document.ocrText.isEmpty ? 'Kein Text erkannt.' : document.ocrText),
        ],
      ),
    );
  }
}
