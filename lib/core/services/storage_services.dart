import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../features/auth/login/data/models/User.dart';

class StorageService {
  static String? token;
  static User? user;

  static const _storage = FlutterSecureStorage(aOptions: AndroidOptions());
  static const String _readNotificationsKey = 'read_notifications';

  static Future<void> saveToken(String value) {
    token = value;
    return _storage.write(key: 'token', value: value);
  }

  static Future<String?> getToken() async {
    final value = await _storage.read(key: 'token');
    token = value;
    return value;
  }

  static Future<void> saveUser(User user) async {
    final jsonString = jsonEncode(user.toJson());
    await _storage.write(key: 'user', value: jsonString);
  }

  static Future<User?> getUser() async {
    final jsonString = await _storage.read(key: 'user');
    if (jsonString == null) return null;

    final userMap = jsonDecode(jsonString) as Map<String, dynamic>;
    final userData = User.fromJson(userMap);
    user = userData;
    return userData;
  }


  static Future<Set<String>> getReadNotifications() async {
    final value = await _storage.read(key: _readNotificationsKey);

    if (value == null) return {};

    return Set<String>.from(jsonDecode(value));
  }

  static Future<void> saveReadNotifications(Set<String> ids) async {
    await _storage.write(
      key: _readNotificationsKey,
      value: jsonEncode(ids.toList()),
    );
  }

  static Future<void> clearAll() async {
    token = null;
    user = null;
    await _storage.deleteAll();
  }
}
