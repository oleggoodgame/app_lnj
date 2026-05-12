import 'package:app_lnj/features/settings/domain/domain_repository_settings.dart';

class LinkUsecase {
  final DomainRepositorySettings repositoryConcert;
  LinkUsecase(this.repositoryConcert);
  Future<void> call(String link) async {
    await repositoryConcert.openLink(link);
  }
}
