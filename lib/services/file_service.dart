import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class FileService {
  Future<String> saveImageLocally(File sourceFile, String documentId) async {
    final dir = await getApplicationDocumentsDirectory();
    final documentsDir = Directory(p.join(dir.path, 'documents'));

    if (!await documentsDir.exists()) {
      await documentsDir.create(recursive: true);
    }

    final extension = p.extension(sourceFile.path).isEmpty
        ? '.jpg'
        : p.extension(sourceFile.path);
    final targetPath = p.join(documentsDir.path, '$documentId$extension');

    await sourceFile.copy(targetPath);
    return targetPath;
  }
}
