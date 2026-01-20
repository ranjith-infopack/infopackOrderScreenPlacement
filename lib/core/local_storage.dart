import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static LocalStorage? _instance;
  static SharedPreferences? _preferences;

  static Future<LocalStorage> getInstance() async {
    _instance ??= LocalStorage();
    _preferences ??= await SharedPreferences.getInstance();
    return _instance!;
  }

  void setString(String key, String value) {
    _toDisk(key, value);
  }

  String getString(String key) {
    return _fromDisk(key);
  }

  void setInt(String key, int value) {
    _toDisk(key, value);
  }

  int? getInt(String key) {
    return int.tryParse(_fromDisk(key));
  }

  /* Core functionality of the local storage */
  dynamic _fromDisk(String key) {
    var value = _preferences!.get(key);
    log('(TRACE) LocalStorage:_getFromDisk. key: $key value: $value');
    return value;
  }

  void _toDisk<T>(String key, T content) {
    log('(TRACE) LocalStorage:_saveStringToDisk. key: $key value: $content');

    if (content == null) {
      _preferences!.remove(key);
    }

    if (content is String) {
      _preferences!.setString(key, content);
    }

    if (content is bool) {
      _preferences!.setBool(key, content);
    }

    if (content is int) {
      _preferences!.setInt(key, content);
    }

    if (content is double) {
      _preferences!.setDouble(key, content);
    }

    if (content is List<String>) {
      _preferences!.setStringList(key, content);
    }
  }
/* END - Core functionality of the local storage */
}
