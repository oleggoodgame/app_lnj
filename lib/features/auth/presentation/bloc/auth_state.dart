import 'package:app_lnj/shared/entities/account_entities.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.authenticated(Account user) = _Authenticated;
  const factory AuthState.error(String message) = _Error;

  const AuthState._();

  bool get isLoading => maybeWhen(loading: () => true, orElse: () => false);

  bool get isError => maybeWhen(error: (_) => true, orElse: () => false);

  String? get errorMessage =>
      maybeWhen(error: (msg) => msg, orElse: () => null);
}