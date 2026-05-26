part of 'profile_bloc.dart';

abstract class ProfileEvent {}

class LoadProfile extends ProfileEvent {
  LoadProfile();
}

class UpdateProfile extends ProfileEvent {
  final User user;
  final Account account;

  UpdateProfile({
    required this.user,
    required this.account,
  });
}