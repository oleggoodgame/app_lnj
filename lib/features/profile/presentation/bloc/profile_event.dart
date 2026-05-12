part of 'profile_bloc.dart';

abstract class ProfileEvent {}

class LoadProfile extends ProfileEvent {
  final User user;
  LoadProfile(this.user);
}

class UpdateProfile extends ProfileEvent {
  final User user;
  final Account account;

  UpdateProfile({
    required this.user,
    required this.account,
  });
}