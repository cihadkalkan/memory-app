import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

import '../models/document.dart';
import '../services/database_service.dart';
import '../services/extraction_service.dart';
import '../services/file_service.dart';
import '../services/ocr_service.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  final _picker = ImagePicker();
  final _ocrService = OcrService();
  final _fileService = FileService();
  final _extractionService = ExtractionService();

  bool _processing = false;
  String? _status;

  Future<void> _pickAndProcess(ImageSource source) async {
    setState(() {
      _processing = true;
      _status = 'Bild wird geladen...';
    });

    try {
      final picked = await _picker.pickImage(source: source, imageQuality: 90);
      if (picked == null) {
        setState(() {
          _processing = false;
          _status = null;
        });
        return;
      }

      final id = const Uuid().v4();
      final localPath = await _fileService.saveImageLocally(File(picked.path), id);

      setState(() => _status = 'Text wird erkannt...');
      final ocrText = await _ocrService.readTextFromImage(localPath);

      setState(() => _status = 'Daten werden gespeichert...');
      final extracted = _extractionService.extractBasicFields(ocrText);

      final document = MemoryDocument(
        id: id,
        imagePath: localPath,
        ocrText: ocrText,
        createdAt: DateTime.now(),
        title: extracted.title,
        company: extracted.company,
        amount: extracted.amount,
        documentType: 'document',
      );

      await DatabaseService.instance.insertDocument(document);

      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _processing = false;
        _status = 'Fehler: $error';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dokument scannen')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: _processing
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(_status ?? 'Verarbeite...'),
                  ],
                )
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FilledButton.icon(
                      onPressed: () => _pickAndProcess(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt_outlined),
                      label: const Text('Foto aufnehmen'),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => _pickAndProcess(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library_outlined),
                      label: const Text('Aus Galerie wählen'),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
