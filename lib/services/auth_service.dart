import '../models/user.dart';

class AuthService {
  static final List<User> _users = [
    const User(
      nama: 'Amanda',
      email: 'm22235560@gmail.com',
      password: '28411023',
    ),
  ];

  static User? currentUser;

  static User? login(String email, String password) {
    for (final u in _users) {
      if (u.email == email && u.password == password) {
        currentUser = u;
        return u;
      }
    }
    return null;
  }

  static String? register(User user) {
    if (_users.any((u) => u.email == user.email)) {
      return 'Email sudah terdaftar';
    }
    _users.add(user);
    return null;
  }

  static void logout() => currentUser = null;
}