import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:my_clan/presentation/features/auth/data/model/login_response.dart';

class SecureStorageService {
  final String _accesskey = 'access_token';

  final FlutterSecureStorage _flutterSecureStorage =
      const FlutterSecureStorage();

  Future<void> deleteAccessToken() async {
    try {
      await _flutterSecureStorage.delete(key: _accesskey);
      debugPrint("deleted access token");
    } catch (e, s) {
      debugPrint('error trying to delete access token $e, $s');
    }
  }

  Future<String?> readAccessToken() async {
    try {
      return await _flutterSecureStorage.read(key: _accesskey);
    } catch (e, s) {
      debugPrint('error trying to read access token $e, $s');
      return null;
    }
  }

  Future<void> writeAccessToken({String? token}) async {
    try {
      await _flutterSecureStorage.write(key: _accesskey, value: token);
    } catch (e, s) {
      debugPrint('error trying to write access token $e $s');
    }
  }

  Future<String?> readUserId() async {
    try {
      return await _flutterSecureStorage.read(key: 'user_id');
    } catch (e, s) {
      debugPrint('error trying to read access token $e, $s');
      return null;
    }
  }

  Future<void> writeUserId({String? userId}) async {
    try {
      await _flutterSecureStorage.write(key: 'user_id', value: userId);
    } catch (e, s) {
      debugPrint('error trying to write access token $e $s');
    }
  }

  Future<String?> readUserEmail() async {
    try {
      return await _flutterSecureStorage.read(key: 'user_email');
    } catch (e, s) {
      debugPrint('error trying to read access token $e, $s');
      return null;
    }
  }

  Future<void> writeUserEmail({String? email}) async {
    try {
      await _flutterSecureStorage.write(key: 'user_email', value: email);
    } catch (e, s) {
      debugPrint('error trying to write access token $e $s');
    }
  }

  Future<void> storeProfile(LoginResponse profileResponse) async {
    final String jsonString = jsonEncode(profileResponse.toJson());
    await _flutterSecureStorage.write(key: 'user_profile', value: jsonString);
  }

  Future<LoginResponse?> getStoredProfile() async {
    final String? jsonString =
        await _flutterSecureStorage.read(key: 'user_profile');

    if (jsonString == null) return null;

    final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
    return LoginResponse.fromJson(jsonMap);
  }

  Future<void> clearData() async {
    try {
      await _flutterSecureStorage.deleteAll();
    } catch (e, s) {
      debugPrint('error trying to delete access token $e, $s');
    }
  }
}
