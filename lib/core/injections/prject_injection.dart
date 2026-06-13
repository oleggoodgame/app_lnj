import 'package:app_lnj/features/auth/domain/usecases/delete_user_case.dart';
import 'package:app_lnj/features/concert/domain/usecase/findConcert_usecase.dart';
import 'package:app_lnj/features/favorite/data/datasource/firebase_dataSource.dart';
import 'package:app_lnj/features/favorite/data/repository/I_favorite_repository.dart';
import 'package:app_lnj/features/favorite/domain/repository/favorite_repository.dart';
import 'package:app_lnj/features/profile/data/datasources/profile_datasources.dart';
import 'package:app_lnj/features/profile/data/repository/profile_repository.dart';
import 'package:app_lnj/features/profile/domain/domain_repository_profile.dart';
import 'package:app_lnj/features/project/data/datasources/project_datasources.dart';
import 'package:app_lnj/features/project/data/repository/project_repository.dart';
import 'package:app_lnj/features/project/domain/project_domain_repository.dart';
import 'package:app_lnj/features/project/domain/usecase/findProject_usecase.dart';
import 'package:app_lnj/features/project/presentation/bloc/project_bloc.dart';
import 'package:app_lnj/features/settings/data/datasource/link_datasource.dart';
import 'package:app_lnj/features/settings/data/repository/settings_repository.dart';
import 'package:app_lnj/features/settings/domain/domain_repository_settings.dart';
import 'package:app_lnj/features/settings/domain/usecase/link_usecase.dart';
import 'package:app_lnj/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:app_lnj/features/shoho/data/datasource/shosho_datasource.dart';
import 'package:app_lnj/features/shoho/data/repository/shosho_repository.dart';
import 'package:app_lnj/features/shoho/domain/urepository/shosho_domain_urepository.dart';
import 'package:app_lnj/features/shoho/domain/usecase/send_message_idea_use_case.dart';
import 'package:app_lnj/features/shoho/domain/usecase/send_message_woman_ovulation_usecase.dart';
import 'package:app_lnj/features/shoho/domain/usecase/sned_message_whoareyou_usecase.dart';
import 'package:app_lnj/features/shoho/presentation/bloc/shosho_bloc.dart';
import 'package:app_lnj/features/store/data/datasources/firebase_datasorce.dart';
import 'package:app_lnj/features/store/data/repository/store_repository.dart';
import 'package:app_lnj/features/store/domain/store_domain_repository.dart';
import 'package:app_lnj/features/store/domain/usecase/findPromo_usecase.dart';
import 'package:app_lnj/features/store/domain/usecase/usepromo_usecase.dart';
import 'package:app_lnj/features/store/presentation/bloc/store_bloc.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> projectsSetUp() async {
  getIt.registerFactory<FindconcertUsecase>(() => FindconcertUsecase(getIt()));
  getIt.registerFactory<FindprojectUsecase>(() => FindprojectUsecase(getIt()));
  getIt.registerFactory<FindStoreUsecase>(() => FindStoreUsecase(getIt()));
  getIt.registerFactory<IFavoriteRepository>(
    () => FavoriteRepository(datasource: getIt()),
  ); // чи це добре реалізовано?
  getIt.registerFactory<FavoriteRepository>(
    () => FavoriteRepository(datasource: getIt()),
  );
  getIt.registerFactory<FirebaseDatasource>(
    () => FirebaseDatasourceImplements(),
  ); // чи це добре реалізовано?
  // getIt.registerSingleton(ShoshoFirebaseDatasource());
  getIt.registerFactory<ShoshoFirebaseDatasource>(
    () => ShoshoFirebaseDatasource(),
  );

  getIt.registerFactory<ProfileDatasources>(() => ProfileDatasources());
  getIt.registerFactory<DomainRepositoryProfile>(
    () => ProfileRepository(remote: getIt()),
  );
  getIt.registerSingleton<ShoshoDomainUrepository>(ShoshoRepository(getIt()));

  getIt.registerFactory<SendMessageIdeaUseCase>(
    () => SendMessageIdeaUseCase(
      shoshoRepository: getIt(),
      profileRepository: getIt(),
    ),
  );
  getIt.registerFactory<SendMessageWhoAreYouUseCase>(
    () => SendMessageWhoAreYouUseCase(
      shoshoRepository: getIt(),
      profileRepository: getIt(),
    ),
  );
  getIt.registerFactory<SendMessageWomanOvulationUsecase>(
    () => SendMessageWomanOvulationUsecase(
      shoshoRepository: getIt(),
      profileRepository: getIt(),
    ),
  );
  getIt.registerCachedFactory<ShoshoBloc>(
    () => ShoshoBloc(
      sendMessageIdeaUseCase: getIt(),
      sendMessageWhoAreYouUseCase: getIt(),
      sendMessageWomanOvulationUsecase: getIt(),
    ),
  );
  getIt.registerSingleton(ProjectDatasources());
  // getIt.registerSingleton(ProjectDomainRepository());// тут понятно чого помилка
  getIt.registerSingleton<ProjectDomainRepository>(
    ProjectRepository(datasources: getIt()),
  );
  getIt.registerFactory<ProjectBloc>(() => ProjectBloc(getIt()));
  getIt.registerFactory<LinkDatasource>(() => LinkDatasource());
  getIt.registerFactory<DomainRepositorySettings>(
    () => SettingsRepository(getIt()),
  );

  getIt.registerFactory<DeleteAccount>(() => DeleteAccount(getIt()));
  getIt.registerFactory<UsepromoUsecase>(() => UsepromoUsecase(getIt()));
  getIt.registerFactory<LinkUsecase>(() => LinkUsecase(getIt()));

  getIt.registerFactory<SettingsBloc>(
    () => SettingsBloc(
      deleteAccount: getIt(),
      usePromo: getIt(),
      linkUse: getIt(),
    ),
  );
  // getIt.registerSingleton(ProjectBloc);
  getIt.registerFactory(() => FirebaseDatasorce());
  // getIt.registerFactory(() => StoreBloc(getIt()));

  getIt.registerFactory<StoreBloc>(() => StoreBloc(getIt()));
  getIt.registerFactory<StoreDomainRepository>(
    () => StoreRepository(datasorce: getIt()),
  );

  getIt.registerFactory(() => ProfileRepository(remote: getIt()));
}
