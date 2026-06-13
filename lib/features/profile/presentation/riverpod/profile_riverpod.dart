import 'package:app_lnj/core/injections/prject_injection.dart';
import 'package:app_lnj/features/profile/data/repository/profile_repository.dart';
import 'package:app_lnj/shared/entities/account_entities.dart';
import 'package:app_lnj/shared/extension/account_extenison.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_riverpod.g.dart';

final profileRerpositoryProvider = Provider<ProfileRepository>((ref) {
  return getIt<ProfileRepository>();
});

@riverpod
class ProfileRiverpod extends _$ProfileRiverpod {
  ProfileRepository get profileRepository =>
      ref.read(profileRerpositoryProvider);
  @override
  Future<Account> build() async {
    final accountModel = await profileRepository.getCurrentProfile();

    return accountModel!.toEntity();
  }


}
