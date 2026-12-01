import 'dart:js_interop';
import 'local_storage.dart';

@JS('window.localStorage')
external _WebStorage? get _browserLocalStorage;

extension type _WebStorage(JSObject _) implements JSObject {
  external String? getItem(String key);
  external void setItem(String key, String value);
}

class _WebLocalStorage implements LocalStorage {
  @override
  Future<String?> read(String key) async {
    try {
      return _browserLocalStorage?.getItem(key);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> write(String key, String value) async {
    try {
      _browserLocalStorage?.setItem(key, value);
    } catch (_) {
      // Ignore storage quota or private-browsing errors
    }
  }
}

LocalStorage getLocalStorage() => _WebLocalStorage();
