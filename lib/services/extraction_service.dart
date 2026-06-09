class ExtractionResult {
  final String title;
  final String? company;
  final String? amount;

  const ExtractionResult({
    required this.title,
    this.company,
    this.amount,
  });
}

class ExtractionService {
  /// MVP placeholder: simple local heuristic.
  /// Later replace this with an LLM call that returns structured JSON.
  ExtractionResult extractBasicFields(String ocrText) {
    final lines = ocrText
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    final title = lines.isEmpty ? 'Unbenanntes Dokument' : lines.first;
    final amountRegex = RegExp(r'(\d+[,.]\d{2})\s?€?');
    final amountMatch = amountRegex.firstMatch(ocrText);

    return ExtractionResult(
      title: title,
      company: lines.isEmpty ? null : lines.first,
      amount: amountMatch?.group(1),
    );
  }
}
