import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthService {
  static const String _userKey = 'user_data';
  static const String _tokenKey = 'auth_token';

  User? _currentUser;
  String? _authToken;

  User? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString(_userKey);
    final token = prefs.getString(_tokenKey);

    if (userData != null && token != null) {
      _currentUser = User.fromJson(jsonDecode(userData));
      _authToken = token;
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      if (email.isNotEmpty && password.isNotEmpty) {
        _currentUser = User(
          id: '1',
          email: email,
          name: email.split('@')[0],
          avatarUrl: '',
          createdAt: DateTime.now(),
          isEmailVerified: true,
        );
        _authToken = 'mock_token_${DateTime.now().millisecondsSinceEpoch}';

        await _saveUserData();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<bool> register(String email, String password, String name) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      if (email.isNotEmpty && password.isNotEmpty && name.isNotEmpty) {
        _currentUser = User(
          id: '1',
          email: email,
          name: name,
          avatarUrl: '',
          createdAt: DateTime.now(),
          isEmailVerified: false,
        );
        _authToken = 'mock_token_${DateTime.now().millisecondsSinceEpoch}';
      
        await _saveUserData();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    _authToken = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    await prefs.remove(_tokenKey);
  }

  Future<void> _saveUserData() async {
    if (_currentUser != null && _authToken != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userKey, jsonEncode(_currentUser!.toJson()));
      await prefs.setString(_tokenKey, _authToken!);
    }
  }

  Future<bool> updateProfile(String name, String avatarUrl) async {
    if (_currentUser == null) return false;

    try {
      _currentUser = _currentUser!.copyWith(
        name: name,
        avatarUrl: avatarUrl,
      );
      await _saveUserData();
      return true;
    } catch (e) {
      return false;
    }
  }
}
