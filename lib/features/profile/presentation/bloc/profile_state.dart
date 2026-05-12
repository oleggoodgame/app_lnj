// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'profile_bloc.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final Account account;

  ProfileLoaded(this.account);
}

class ProfileError extends ProfileState {
  final String message;

  ProfileError(this.message);
}