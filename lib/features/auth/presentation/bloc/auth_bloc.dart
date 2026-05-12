import 'package:app_lnj/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:app_lnj/features/auth/domain/usecases/login_usecase.dart';
import 'package:app_lnj/features/auth/domain/usecases/logout_usecase.dart';
import 'package:app_lnj/features/auth/domain/usecases/signup_usecase.dart';
import 'package:app_lnj/features/auth/presentation/bloc/auth_event.dart';
import 'package:app_lnj/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final SignupUseCase signupUseCase;
  final LogoutUseCase logoutUseCase;
  final GetCurrentUserUseCase getCurrentUserUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.signupUseCase,
    required this.logoutUseCase,
    required this.getCurrentUserUseCase,
  }) : super(const AuthState.initial()) {
    on<AuthEvent>((event, emit) async {
      await event.when(
        login: (email, password) async {
          emit(const AuthState.loading());
          try {
            final user = await loginUseCase(email, password);
            emit(AuthState.authenticated(user));
          } catch (e) {
            emit(AuthState.error(e.toString()));
          }
        },
        signup: (email, password, name, surname) async {
          emit(const AuthState.loading());
          try {
            final user = await signupUseCase(email, password, name, surname);
            emit(AuthState.authenticated(user));
          } catch (e) {
            emit(AuthState.error(e.toString()));
          }
        },
        logout: () async {
          await logoutUseCase();
          emit(const AuthState.initial());
        },
        checkAuth: () async {
          final user = await getCurrentUserUseCase();
          if (user != null) {
            emit(AuthState.authenticated(user));
          } else {
            emit(const AuthState.initial());
          }
        },
      );
    });
  }
}
