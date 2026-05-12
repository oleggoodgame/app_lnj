import 'package:app_lnj/features/auth/data/datasources/auth_datasources.dart';
import 'package:app_lnj/features/auth/domain/repository/auth_repository.dart';
import 'package:app_lnj/shared/entities/account_entities.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<Account> login(String email, String password) async {
    try {
      final result = await remote.login(email, password);

      return result;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? "Auth error");
    }
  }

  Future<Account?> getCurrentUser() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return null;

    return remote.getCurrentUser(user);
  }

  @override
  Future<void> logout() async {
    await remote.logout();
  }

  @override
  Future<Account> signup(
    String email,
    String password,
    String name,
    String surname,
  ) async {
    try {
      final result = await remote.signup(email, password, name, surname);

      return result;
    } on FirebaseAuthException catch (e) {
      throw Exception(e.message ?? "Auth error");
    }
  }

  @override
  Future<void> deleteAccount() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      throw Exception("No user");
    }

    await remote.deleteAccount(user);
  }
}
