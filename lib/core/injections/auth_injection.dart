import 'package:app_lnj/features/concert/data/datasources/concert_datasources.dart';
import 'package:app_lnj/features/concert/data/repository/concert_repository.dart';
import 'package:app_lnj/features/concert/domain/domain_repository_concert.dart';
import 'package:app_lnj/features/concert/presentation/bloc/concert_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:app_lnj/features/auth/data/datasources/auth_datasources.dart';
import 'package:app_lnj/features/auth/data/repository/authdata_repository.dart';
import 'package:app_lnj/features/auth/domain/repository/auth_repository.dart';
import 'package:app_lnj/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:app_lnj/features/auth/domain/usecases/login_usecase.dart';
import 'package:app_lnj/features/auth/domain/usecases/logout_usecase.dart';
import 'package:app_lnj/features/auth/domain/usecases/signup_usecase.dart';
import 'package:app_lnj/features/auth/presentation/bloc/auth_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory<ConcertBloc>(
    () => ConcertBloc(sl())..add(ConcertLoad()),
  );
  sl.registerFactory<DomainRepositoryConcert>(
    () { return ConcertRepository(sl());},
  );
  sl.registerFactory<ConcertDatasources>(() => ConcertDatasources());

  sl.registerFactory<AuthRemoteDataSource>(() => AuthRemoteDataSource());
  sl.registerFactory<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerFactory(() => LoginUseCase(sl()));
  sl.registerFactory(() => SignupUseCase(sl()));
  sl.registerFactory(() => LogoutUseCase(sl()));
  sl.registerFactory(() => GetCurrentUserUseCase(sl()));

  sl.registerFactory(
    () => AuthBloc(
      loginUseCase: sl(),
      signupUseCase: sl(),
      logoutUseCase: sl(),
      getCurrentUserUseCase: sl(),
    ),
  );
}
