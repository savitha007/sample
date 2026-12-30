class DemoUser {
  const DemoUser({
    required this.name,
    required this.email,
    required this.password,
  });

  final String name;
  final String email;
  final String password;
}

class AuthResult {
  const AuthResult({required this.success, this.errorMessage, this.user});

  final bool success;
  final String? errorMessage;
  final DemoUser? user;
}

/// Lightweight local demo authentication service (no backend required).
class AuthService {
  AuthService() {
    _users['parent@specialpro.demo'] = const DemoUser(
      name: 'Priya Patel',
      email: 'parent@specialpro.demo',
      password: 'Password123',
    );
  }

  final Map<String, DemoUser> _users = {};
  DemoUser? _currentUser;
  bool _isGuest = false;

  DemoUser? get currentUser => _currentUser;
  bool get isGuest => _isGuest;
  bool get isSignedIn => _currentUser != null || _isGuest;

  AuthResult login({required String email, required String password}) {
    final normalized = email.trim().toLowerCase();
    final user = _users[normalized];

    if (user == null) {
      return const AuthResult(
        success: false,
        errorMessage: 'No account found for this email address.',
      );
    }
    if (user.password != password) {
      return const AuthResult(
        success: false,
        errorMessage: 'Incorrect password. Please try again.',
      );
    }

    _currentUser = user;
    _isGuest = false;
    return AuthResult(success: true, user: user);
  }

  AuthResult signUp({
    required String name,
    required String email,
    required String password,
  }) {
    final normalized = email.trim().toLowerCase();
    if (_users.containsKey(normalized)) {
      return const AuthResult(
        success: false,
        errorMessage: 'An account with this email already exists.',
      );
    }

    final user = DemoUser(
      name: name.trim(),
      email: normalized,
      password: password,
    );
    _users[normalized] = user;
    _currentUser = user;
    _isGuest = false;
    return AuthResult(success: true, user: user);
  }

  AuthResult sendPasswordReset(String email) {
    final normalized = email.trim().toLowerCase();
    if (normalized.isEmpty) {
      return const AuthResult(
        success: false,
        errorMessage: 'Please enter your email address.',
      );
    }
    return const AuthResult(success: true);
  }

  void continueAsGuest() {
    _currentUser = null;
    _isGuest = true;
  }

  void signOut() {
    _currentUser = null;
    _isGuest = false;
  }
}
