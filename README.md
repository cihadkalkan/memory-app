# Personal Memory App MVP

Local-first Flutter MVP for saving document photos, extracting OCR text and searching saved documents.

## Current MVP features

- Home screen with saved documents
- Capture/import document photo
- Store photo path locally
- Run OCR via Google ML Kit text recognition
- Save OCR text and metadata in local SQLite
- Simple text search over saved documents
- Chat screen placeholder for local RAG/chat later

## Setup

```bash
flutter pub get
flutter run
```

## Next milestones

1. Test photo import + OCR on Android/iOS device.
2. Add structured extraction: company, date, amount, warranty date.
3. Add reminders for warranties/contracts.
4. Add chat retrieval: search relevant documents, then ask an LLM.
5. Optional encrypted cloud backup later.

## Notes

This starter keeps documents local by default. S3/cloud sync should be a Premium feature later, ideally encrypted before upload.
