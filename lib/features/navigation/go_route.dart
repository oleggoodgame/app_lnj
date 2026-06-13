import 'package:app_lnj/core/injections/auth_injection.dart';
import 'package:app_lnj/core/injections/prject_injection.dart';
import 'package:app_lnj/features/auth/presentation/login_screen.dart';
import 'package:app_lnj/features/auth/presentation/provider/auth_provider.dart';
import 'package:app_lnj/features/auth/presentation/signup_screen.dart';
import 'package:app_lnj/features/concert/domain/entity/concert_entity.dart';
import 'package:app_lnj/features/concert/presentation/bloc/concert_bloc.dart';
import 'package:app_lnj/features/concert/presentation/screen/add_concert_screen.dart';
import 'package:app_lnj/features/concert/presentation/screen/concert_screen.dart';
import 'package:app_lnj/features/concert/presentation/screen/edit_concert_screen.dart';
import 'package:app_lnj/features/favorite/presentation/screen/favorite_screen.dart';
import 'package:app_lnj/features/navigation/presentation/menu_screen.dart';
import 'package:app_lnj/features/profile/data/datasources/profile_datasources.dart';
import 'package:app_lnj/features/profile/data/repository/profile_repository.dart';
import 'package:app_lnj/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:app_lnj/features/profile/presentation/profile_screen.dart';
import 'package:app_lnj/features/project/domain/entity/project_entity.dart';
import 'package:app_lnj/features/project/presentation/bloc/project_bloc.dart';
import 'package:app_lnj/features/project/presentation/screen/project_add_screen.dart';
import 'package:app_lnj/features/project/presentation/screen/project_description_screen.dart';
import 'package:app_lnj/features/project/presentation/screen/projects_screen.dart';
import 'package:app_lnj/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:app_lnj/features/settings/presentation/screen/settings_screen.dart';
import 'package:app_lnj/features/shoho/domain/enum/message_enum.dart';
import 'package:app_lnj/features/shoho/presentation/bloc/shosho_bloc.dart';
import 'package:app_lnj/features/shoho/presentation/screen/shoho_screen.dart';
import 'package:app_lnj/features/shoho/presentation/widget/multi_widget.dart';
import 'package:app_lnj/features/store/domain/entity/store_entity.dart';
import 'package:app_lnj/features/store/presentation/bloc/store_bloc.dart';
import 'package:app_lnj/features/store/presentation/screen/store_add_screen.dart';
import 'package:app_lnj/features/store/presentation/screen/store_description_screen.dart';
import 'package:app_lnj/features/store/presentation/screen/store_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    redirect: (context, state) {
      final auth = ref.watch(authStateProvider);
      final loggedIn = auth.value != null;

      final isAuthRoute =
          state.uri.path == '/login' || state.uri.path == '/signup';

      if (!loggedIn && !isAuthRoute) {
        return '/login';
      }

      if (loggedIn && isAuthRoute) {
        return '/menu';
      }

      return null;
    },
    initialLocation: '/menu',
    routes: [
      GoRoute(
        path: '/menu',
        name: 'menu',
        builder: (context, state) => MenuScreen(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) {
          final data = ProfileDatasources();
          final repo = ProfileRepository(remote: data);

          return BlocProvider(
            create: (context) => ProfileBloc(repo)..add(LoadProfile()),
            child: const ProfileScreen(),
          );
        },
      ),
      GoRoute(
        path: '/concerts',
        name: 'concerts',
        builder: (context, state) {
          // final data = ConcertDatasources();
          // final repo = ConcertRepository(data);
          return BlocProvider(
            create: (_) => sl<ConcertBloc>(),
            child: Scaffold(
              appBar: AppBar(
                title: Text("КОНЦЕРТИ"),
                actions: [
                  IconButton(
                    onPressed: () => context.push('/concerts/add_concert'),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              body: ConcertScreen(),
            ),
          );
        },
        routes: [
          GoRoute(
            path: 'add_concert',
            name: 'add_concert',
            builder: (context, state) {
              return BlocProvider(
                create: (_) => sl<ConcertBloc>(),
                child: Scaffold(appBar: AppBar(), body: AddConcertScreen()),
              );
            },
          ),
          GoRoute(
            path: 'edit_concert',
            name: 'edit_concert',
            builder: (context, state) {
              final concertEntity = state.extra as ConcertEntity;
              return BlocProvider(
                create: (_) => sl<ConcertBloc>(),
                child: Scaffold(
                  appBar: AppBar(),
                  body: EditConcertScreen(concertEntity: concertEntity),
                ),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/project',
        name: 'project',
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<ProjectBloc>(),
            child: Scaffold(
              body: ProjectsScreen(),
              appBar: AppBar(
                title: Text("PROJECTS"),
                actions: [
                  IconButton(
                    onPressed: () async {
                      context.push('/project/add_project');
                    },
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ),
          );
        },
        routes: [
          GoRoute(
            path: 'add_project',
            name: 'add_project',
            builder: (context, state) {
              return BlocProvider(
                create: (_) => getIt<ProjectBloc>(),
                child: Scaffold(appBar: AppBar(), body: AddProjectScreen()),
              );
            },
          ),
          GoRoute(
            path: 'project_description',
            name: 'project_description',
            builder: (context, state) {
              final project = state.extra as ProjectEntity;
              return Scaffold(
                appBar: AppBar(),
                body: ProjectDescriptionScreen(project),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/store',
        name: 'store',
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<StoreBloc>(),
            child: Scaffold(
              body: StoresScreen(),
              appBar: AppBar(
                title: Text("Store"),
                actions: [
                  IconButton(
                    onPressed: () async {
                      context.push('/store/add_store');
                    },
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ),
          );
        },
        routes: [
          GoRoute(
            path: 'add_store',
            name: 'add_store',
            builder: (context, state) {
              return BlocProvider(
                create: (_) => getIt<StoreBloc>(),
                child: Scaffold(appBar: AppBar(), body: AddStoreScreen()),
              );
            },
          ),
          GoRoute(
            path: 'store_info',
            name: 'store_info',
            builder: (context, state) {
              final store = state.extra as StoreEntity;
              return Scaffold(
                appBar: AppBar(),
                body: StoreDescriptionScreen(store: store),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/settings',
        name: 'settings',
        builder: (context, state) {
          return BlocProvider(
            create: (buildContext) => getIt<SettingsBloc>(),
            child: Scaffold(
              appBar: AppBar(title: Text('Settings')),
              body: SettingsScreen(),
            ),
          );
        },
      ),
      GoRoute(
        path: '/shosho',
        name: 'shosho',
        builder: (context, state) {
          return BlocProvider(
            create: (_) => getIt<ShoshoBloc>(),
            child: Center(child: ShohoScreen()),
          );
        },
        routes: [
          GoRoute(
            path: 'multishosho',
            name: 'multishosho',
            builder: (context, state) {
              final messageEnum = state.extra as MessageEnum;
              return BlocProvider(
                create: (_) => getIt<ShoshoBloc>(),
                child: Scaffold(
                  appBar: AppBar(),
                  body: MultiMassageWidget(
                    messageEnum: messageEnum,
                    title: messageEnum.toString(),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      GoRoute(
        path: '/favorite',
        name: 'favorite',
        builder: (context, state) {
          return Scaffold(appBar: AppBar(), body: const FavoriteScreen());
        },
      ),
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) {
          print("LOGIN SCREEN BUILT");
          return LoginScreen();
        },
      ),
      GoRoute(
        path: '/signup',
        name: 'signup',
        builder: (context, state) => SignupScreen(),
      ),
    ],
  );
});
