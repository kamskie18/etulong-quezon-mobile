import 'local_storage.dart';

class _StubLocalStorage implements LocalStorage {
  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) async {}
}

LocalStorage getLocalStorage() => _StubLocalStorage();
