// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:app_lnj/shared/entities/account_entities.dart';
import 'package:app_lnj/shared/model/account_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:app_lnj/features/profile/data/datasources/profile_datasources.dart';
import 'package:app_lnj/features/profile/domain/domain_repository_profile.dart';

class ProfileRepository implements DomainRepositoryProfile {
  final ProfileDatasources remote;

  ProfileRepository({required this.remote});

  @override
  Future<AccountModel?> getCurrentProfile() {
    return remote.getCurrentProfile();
  }

  @override
  Future<void> updateProfile(User user, Account account) {
    final currentUser = FirebaseAuth.instance.currentUser;

    final model = AccountModel(
      id: account.id,
      email: account.email,
      accountRole: account.accountRole,
      name: account.name,
      surname: account.surname,
      displayedName: account.displayedName,
      address: account.address,
    );

    return remote.updateProfile(currentUser!, model);
  }

  @override
  Future<void> setAdmin(String email) async {
    await remote.setAdmin(email);
  }

  @override
  Future<void> setUser(String email) async {
    await remote.setUser(email);
  }
}
