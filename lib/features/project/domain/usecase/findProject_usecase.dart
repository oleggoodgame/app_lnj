import 'package:app_lnj/core/injections/prject_injection.dart';
import 'package:app_lnj/features/project/domain/entity/project_entity.dart';
import 'package:app_lnj/features/project/domain/project_domain_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final projectProvider = FutureProvider.family((ref, String id) async {
  final usecase = getIt<FindprojectUsecase>();

  return await usecase(id);
});

class FindprojectUsecase {
  final ProjectDomainRepository repository;

  FindprojectUsecase(this.repository);

  Future<ProjectEntity> call(String id) {
    return repository.findProject(id);
  }
}
