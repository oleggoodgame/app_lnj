import 'package:app_lnj/core/injections/prject_injection.dart';
import 'package:app_lnj/features/store/domain/entity/store_entity.dart';
import 'package:app_lnj/features/store/domain/store_domain_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final storeProvider = FutureProvider.family(
  (ref, String id) async {

    final usecase = getIt<FindStoreUsecase>();

    return await usecase(id);
  },
);
class FindStoreUsecase {
  final StoreDomainRepository repository;

  FindStoreUsecase(this.repository);

  Future<StoreEntity> call(String id) {
    return repository.findStore(id);
  }}
