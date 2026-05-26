import 'package:app_lnj/core/injections/prject_injection.dart';
import 'package:app_lnj/features/concert/domain/domain_repository_concert.dart';
import 'package:app_lnj/features/concert/domain/entity/concert_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final concertProvider = FutureProvider.family(
  (ref, String id) async {

    final usecase = getIt<FindconcertUsecase>();

    return await usecase(id);
  },
);
class FindconcertUsecase {
  final DomainRepositoryConcert repository;

  FindconcertUsecase(this.repository);

  Future<ConcertEntity> call(String id) {
    return repository.findConcert(id);
  }
}
