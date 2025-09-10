import '../models/user.dart';
import '../services/auth_service.dart';
import '../core/providers/base_provider.dart';

class AuthProvider extends BaseProvider {
  final AuthService _authService;
  User? _user;

  AuthProvider(this._authService);

  User? get user => _user;
  bool get isLoggedIn => _user != null;

  Future<void> initialize() async {
    await executeWithLoading(() async {
      await _authService.initialize();
      _user = _authService.currentUser;
      notifyListeners();
    });
  }

  Future<bool> login(String email, String password) async {
    return await executeWithLoading(() async {
      final success = await _authService.login(email, password);
      if (success) {
        _user = _authService.currentUser;
        notifyListeners();
        setSuccess('Welcome back!');
        return true;
      } else {
        setError('Invalid email or password');
        return false;
      }
    });
  }

  Future<bool> register(String email, String password, String name) async {
    return await executeWithLoading(() async {
      final success = await _authService.register(email, password, name);
      if (success) {
        _user = _authService.currentUser;
        notifyListeners();
        setSuccess('Account created successfully!');
        return true;
      } else {
        setError('Registration failed. Please try again.');
        return false;
      }
    });
  }

  Future<void> logout() async {
    await executeWithLoading(() async {
      await _authService.logout();
      _user = null;
      notifyListeners();
    });
  }

  Future<bool> updateProfile(String name, String avatarUrl) async {
    return await executeWithLoading(() async {
      final success = await _authService.updateProfile(name, avatarUrl);
      if (success) {
        _user = _authService.currentUser;
        notifyListeners();
        setSuccess('Profile updated successfully!');
        return true;
      } else {
        setError('Failed to update profile');
        return false;
      }
    });
  }
}
