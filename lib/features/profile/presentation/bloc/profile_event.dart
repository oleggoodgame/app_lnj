part of 'profile_bloc.dart';

abstract class ProfileEvent {}

class LoadProfile extends ProfileEvent {
  LoadProfile();
}

class UpdateProfile extends ProfileEvent {
  final User user;
  final Account account;

  UpdateProfile({required this.user, required this.account});
}

class AddAdmin extends ProfileEvent {
  final String email;
  AddAdmin({required this.email});
}

class ChangeUser extends ProfileEvent {
  final String email;
  ChangeUser({required this.email});
}