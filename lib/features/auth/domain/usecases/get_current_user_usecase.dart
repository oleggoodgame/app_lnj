import 'package:app_lnj/features/auth/domain/repository/auth_repository.dart';
import 'package:app_lnj/shared/entities/account_entities.dart';

class GetCurrentUserUseCase {
  final AuthRepository repository;

  GetCurrentUserUseCase(this.repository);

  Future<Account?> call() {
    return repository.getCurrentUser();
  }
}