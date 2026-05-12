import 'package:app_lnj/features/auth/domain/repository/auth_repository.dart';
import 'package:app_lnj/shared/entities/account_entities.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Account> call(String email, String password) {
    return repository.login(email, password);
  }
}