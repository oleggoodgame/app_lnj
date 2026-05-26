import 'package:app_lnj/shared/entities/account_entities.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class DomainRepositoryProfile {
  Future<Account?> getCurrentProfile();
  Future<void> updateProfile(User user, Account acount);
  Future<void> setAdmin(String email);
  Future<void> setUser(String email);
}
