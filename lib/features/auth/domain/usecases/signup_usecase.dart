
import 'package:app_lnj/features/auth/domain/repository/auth_repository.dart';
import 'package:app_lnj/shared/entities/account_entities.dart';

class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase(this.repository);

  Future<Account> call(
    String email,
    String password,
    String name,
    String surname,
  ) {
    return repository.signup(email, password, name, surname);
  }
}
