import 'package:app_lnj/features/auth/domain/repository/auth_repository.dart';

class DeleteAccount {
  final AuthRepository repository;

  DeleteAccount(this.repository);

  Future<void> call() {
    return repository.deleteAccount();
  }
}