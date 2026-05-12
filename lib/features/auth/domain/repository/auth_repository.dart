import 'package:app_lnj/shared/entities/account_entities.dart';
abstract class AuthRepository {
  Future<Account> login(String email, String password);
  Future<Account> signup(
    String email,
    String password,
    String name,
    String surname,
  );
  Future<Account?> getCurrentUser();
  Future<void> logout();
  Future<void> deleteAccount();
}
