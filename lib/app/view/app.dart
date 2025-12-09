import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter_showcase/app/app.dart';
import 'package:flutter_showcase/auth/auth.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

class FlutterShowcaseApp extends StatefulWidget {
  const FlutterShowcaseApp({super.key});

  @override
  State<FlutterShowcaseApp> createState() => _FlutterShowcaseAppState();
}

class _FlutterShowcaseAppState extends State<FlutterShowcaseApp> {
  final AppStates _appStates = GetIt.instance<AppStates>();
  final ThemeServiceProvider _themeServiceProvider =
      GetIt.instance<ThemeServiceProvider>();

  /// A stream subscription for handling BoxEvent changes related to authentication state.
  late StreamSubscription<BoxEvent> _authStateSubscription;

  @override
  void initState() {
    /// Subscribes to changes in the Hive box containing sessions and listens for authentication state changes.
    ///
    /// The [onAuthStateChanged] callback function will be called whenever there is a change in the authentication state.
    _authStateSubscription =
        Hive.box<String>(GetIt.instance<AppSettings>().sessionSecretKey)
            .watch()
            .listen(onAuthStateChanged);

    /// Listens to changes in the theme mode provided by the [_themeServiceProvider].
    /// If the theme mode is set to [ThemeMode.dark], it sets the system UI overlay style to dark.
    /// Otherwise, it sets the system UI overlay style to the default.
    _themeServiceProvider.addListener(() {
      if (_themeServiceProvider.themeMode == ThemeMode.dark) {
        ThemeServiceProvider.setSystemUIOverlayStyle(isDark: true);
      } else {
        ThemeServiceProvider.setSystemUIOverlayStyle();
      }
    });
    super.initState();
  }

  /// Callback function that is triggered when the authentication state changes.
  ///
  /// It updates the current session in the app state based on the provided [event].
  /// If the [event] value is not null, it sets the current session to the value of the event.
  /// If the [event] value is null, it resets the app state to the initial state by setting the current session to null and isInitialized to false.
  ///
  /// **Note**: In the future, we'll also use this function to clear saved user cache related data from other services.
  void onAuthStateChanged(BoxEvent event) {
    log('onAuthStateChanged: ${event.value}', name: 'FlutterShowcaseAppState');
    if (event.value != null && event.value is String) {
      _appStates.currentSession = Session.fromJson(
          jsonDecode(event.value as String) as Map<String, dynamic>);
    } else {
      _appStates
        ..currentSession = null
        ..isInitialized =
            false; // Reset the app state to initial state when the user logs out
    }
  }

  @override
  void dispose() {
    _authStateSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => GetIt.instance<AppSettings>()),
        ChangeNotifierProvider(
            create: (_) => GetIt.instance<ThemeServiceProvider>()),
      ],
      child: Builder(
        builder: (context) {
          return MaterialApp.router(
            title: 'FlutterShowcase App',
            theme: context.watch<ThemeServiceProvider>().lightTheme,
            themeMode: context.watch<ThemeServiceProvider>().themeMode,
            routerConfig: GetIt.instance<AppRouter>().goRouter,
            builder: (context, child) => OverlayUtility(
              child: child,
            ),
          );
        },
      ),
    );
  }
}
