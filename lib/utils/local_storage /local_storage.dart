import 'package:get_storage/get_storage.dart';

class kLocalStorage{
  static final kLocalStorage _instance = kLocalStorage._internal();

  factory kLocalStorage() {
    return _instance;
  }

  kLocalStorage._internal();

  final _storage = GetStorage();

  Future<void> saveData<T>(String key, T value) async {
    await _storage.write(key, value);
  }

  dynamic readData (String key){
    return _storage.read(key);
  }

  Future<void> removeData(String key) async {
    await _storage.remove(key);
  }

  Future<void> clearStorage() async {
    await _storage.erase();
  }
}