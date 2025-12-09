import 'dart:async';

import 'package:flutter_showcase/app/app.dart';
import 'package:flutter_showcase/auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/services.dart';

/// Returns the instance of the GetIt service locator.
///
/// The GetIt service locator is a singleton class that provides a convenient way to access
/// and manage dependencies in your application. This getter method returns the instance
/// of the GetIt service locator.

GetIt get getIt => GetIt.instance;

/// Boots up the application by initializing necessary components and running the provided builder function.
///
/// The [builder] function is responsible for creating the root widget of the application.
/// The [environment] parameter specifies the environment in which the application is running.
/// This function sets up error handling, initializes Flutter bindings, and registers singletons for various services.

Future<void> bootstrap(FutureOr<Widget> Function() builder,
    {required AppEnvironment environment}) async {
  FlutterError.onError = (details) {
    debugPrintStack(
        stackTrace: details.stack,
        label: details.exceptionAsString(),
        maxFrames: 10);
  };
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await hiveInit();
  await setup(environment: environment);
  runApp(await builder());
}

/// Sets up the application by registering necessary dependencies and initializing services.
///
/// The [environment] parameter specifies the application environment.
/// It registers the Classes as singletons using the GetIt service locator.

Future<void> setup({required AppEnvironment environment}) async {
  getIt
    ..registerSingleton<AppSettings>(AppSettings(environment))
    ..registerSingletonAsync<AppStates>(() async {
      await Hive.openBox<bool>('states');
      return AppStates();
    })
    ..registerSingletonAsync<AuthService>(() async {
      await Hive.openBox<String>(getIt<AppSettings>().sessionSecretKey);
      return AuthService();
    })
    ..registerSingletonWithDependencies(AppRouter.new, dependsOn: [AppStates])
    ..registerSingleton<ThemeServiceProvider>(ThemeServiceProvider());

  await getIt.allReady();
}

/// Initializes Hive database for Flutter.
/// This function must be called before using any Hive functionality.
/// Returns a Future that completes when the initialization is done.
Future<void> hiveInit() async {
  await Hive.initFlutter();
}
