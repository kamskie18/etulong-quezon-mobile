import 'local_storage_stub.dart'
    if (dart.library.io) 'local_storage_io.dart'
    if (dart.library.js_interop) 'local_storage_web.dart';

abstract class LocalStorage {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
}

LocalStorage createLocalStorage() => getLocalStorage();
