import 'package:app_lnj/core/injections/auth_injection.dart';
import 'package:app_lnj/core/injections/prject_injection.dart';
import 'package:app_lnj/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:app_lnj/features/navigation/go_route.dart';
import 'package:app_lnj/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // final prefs = await SharedPreferences.getInstance();
  await init();
  await projectsSetUp();
  runApp(ProviderScope(child: MyApp()));
}
class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  
  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<AuthBloc>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Flutter Demo',
        routerConfig: router,
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.black,
          appBarTheme: AppBarTheme(
            titleTextStyle: TextStyle(
              color: Colors.white,
            ),
            backgroundColor: Colors.grey.shade900,
            iconTheme: const IconThemeData(
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
