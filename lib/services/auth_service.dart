import '../models/user.dart';

class AuthService {
  UserModel? _currentUser;

  // Mock login
  UserModel? login(String email, String password) {
    if (email.isNotEmpty && password.isNotEmpty) {
      _currentUser = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: "Test User",
        email: email,
      );
      return _currentUser;
    }
    return null;
  }

  // Mock signup
  UserModel? signup(String name, String email, String password) {
    if (name.isNotEmpty && email.isNotEmpty && password.isNotEmpty) {
      _currentUser = UserModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
      );
      return _currentUser;
    }
    return null;
  }

  // Logout
  void logout() {
    _currentUser = null;
  }

  UserModel? get currentUser => _currentUser;
}
