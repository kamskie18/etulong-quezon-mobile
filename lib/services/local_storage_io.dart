import 'dart:io';
import 'local_storage.dart';

class _IoLocalStorage implements LocalStorage {
  Future<File> _resolveFile(String key) async {
    Directory baseDir;
    if (Platform.isWindows) {
      final appData = Platform.environment['LOCALAPPDATA'];
      if (appData != null && appData.isNotEmpty) {
        baseDir = Directory('$appData\\eTulongQuezon');
      } else {
        baseDir = Directory('${Directory.systemTemp.path}\\eTulongQuezon');
      }
    } else if (Platform.isAndroid) {
      const androidAppFiles =
          '/data/data/com.cmu.it3b05.etulong_quezon/files';
      final dir = Directory(androidAppFiles);
      if (await dir.exists()) {
        baseDir = dir;
      } else {
        baseDir = Directory('${Directory.systemTemp.path}/eTulongQuezon');
      }
    } else {
      baseDir = Directory('${Directory.systemTemp.path}/eTulongQuezon');
    }

    if (!await baseDir.exists()) {
      await baseDir.create(recursive: true);
    }
    final sep = Platform.pathSeparator;
    return File('${baseDir.path}$sep$key.json');
  }

  @override
  Future<String?> read(String key) async {
    try {
      final file = await _resolveFile(key);
      if (await file.exists()) {
        return await file.readAsString();
      }
    } catch (_) {
      // Ignore storage read errors in restricted/test environments
    }
    return null;
  }

  @override
  Future<void> write(String key, String value) async {
    try {
      final file = await _resolveFile(key);
      await file.writeAsString(value);
    } catch (_) {
      // Ignore storage write errors in restricted/test environments
    }
  }
}

LocalStorage getLocalStorage() => _IoLocalStorage();
