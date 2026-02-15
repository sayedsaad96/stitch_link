import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';

class MockAuthRepository implements AuthRepository {
  @override
  Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    if (email == 'error@test.com') {
      throw Exception('Invalid Credentials');
    }
    // Return different roles based on email
    final role = email.contains('factory') ? UserRole.factory : UserRole.brand;

    return User(id: '123', email: email, name: 'Test User', role: role);
  }

  @override
  Future<User> signup(
    String name,
    String email,
    String password,
    UserRole role,
  ) async {
    await Future.delayed(const Duration(seconds: 2));
    return User(id: '456', email: email, name: name, role: role);
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Future<User?> getCurrentUser() async {
    // Return null for now to force login
    return null;
  }
}
