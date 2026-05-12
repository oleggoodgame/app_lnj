import 'package:app_lnj/features/store/domain/store_domain_repository.dart';

class UsepromoUsecase {
  final StoreDomainRepository repository;

  UsepromoUsecase(this.repository);

  Future<void> call(String promo) {
    return repository.usePromocod(promo);
  }
}
