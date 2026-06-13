import 'package:app_lnj/features/settings/data/datasource/link_datasource.dart';
import 'package:app_lnj/features/settings/domain/domain_repository_settings.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SettingsRepository implements DomainRepositorySettings {
  final LinkDatasource linkDatasource;
  SettingsRepository(this.linkDatasource);
  @override
  Future<void> openLink(String link) async {
    try {
      await linkDatasource.openLink(link);
    } catch (e) {
      print(e);
    }
  }

  @override
  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
    
  }
}
