import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_event.freezed.dart';
// part of 'auth_bloc.dart';
@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.login(String email, String password) = _Login;

  const factory AuthEvent.signup(
    String email,
    String password,
    String name,
    String surname,
  ) = _Signup;

  const factory AuthEvent.logout() = _Logout;

  const factory AuthEvent.checkAuth() = _CheckAuth;
}