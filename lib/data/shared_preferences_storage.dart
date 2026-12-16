import 'package:shared_preferences/shared_preferences.dart';

import 'storage.dart';

/// Device-backed key/value storage for user-owned app preferences.
class SharedPreferencesStorage implements KeyValueStorage {
  @override
  Future<String?> read(String key) async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getString(key);
  }

  @override
  Future<void> write(String key, String value) async {
    final preferences = await SharedPreferences.getInstance();
    final stored = await preferences.setString(key, value);
    if (!stored) {
      throw StateError(
        'SharedPreferences did not persist the requested value.',
      );
    }
  }
}
