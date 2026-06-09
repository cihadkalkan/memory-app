class MemoryDocument {
  final String id;
  final String imagePath;
  final String ocrText;
  final DateTime createdAt;
  final String? title;
  final String? documentType;
  final String? company;
  final String? amount;
  final DateTime? documentDate;
  final DateTime? warrantyUntil;

  const MemoryDocument({
    required this.id,
    required this.imagePath,
    required this.ocrText,
    required this.createdAt,
    this.title,
    this.documentType,
    this.company,
    this.amount,
    this.documentDate,
    this.warrantyUntil,
  });

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'image_path': imagePath,
      'ocr_text': ocrText,
      'created_at': createdAt.toIso8601String(),
      'title': title,
      'document_type': documentType,
      'company': company,
      'amount': amount,
      'document_date': documentDate?.toIso8601String(),
      'warranty_until': warrantyUntil?.toIso8601String(),
    };
  }

  factory MemoryDocument.fromMap(Map<String, Object?> map) {
    return MemoryDocument(
      id: map['id'] as String,
      imagePath: map['image_path'] as String,
      ocrText: map['ocr_text'] as String? ?? '',
      createdAt: DateTime.parse(map['created_at'] as String),
      title: map['title'] as String?,
      documentType: map['document_type'] as String?,
      company: map['company'] as String?,
      amount: map['amount'] as String?,
      documentDate: map['document_date'] == null
          ? null
          : DateTime.parse(map['document_date'] as String),
      warrantyUntil: map['warranty_until'] == null
          ? null
          : DateTime.parse(map['warranty_until'] as String),
    );
  }
}
