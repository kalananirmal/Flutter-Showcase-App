import 'package:flutter_showcase/app/app.dart';
import 'package:flutter_showcase/auth/auth.dart';
import 'package:flutter_showcase/more/more.dart';
import 'package:flutter_showcase/profile/profile.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey =
    GlobalKey<NavigatorState>();

class AppRouter {
  AppRouter();
  final AppStates _appStates = GetIt.instance<AppStates>();

  GoRouter get goRouter => _goRouter;

  late final GoRouter _goRouter = GoRouter(
    refreshListenable: _appStates,
    initialLocation:
        '${_appStates.homePrefix}/${Pages.home.toPath(isSubRoute: true)}',
    navigatorKey: _rootNavigatorKey,
    routes: [
      GoRoute(
        path: Pages.splash.toPath(),
        name: Pages.splash.toPathName(),
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const SplashPage(),
        ),
      ),
      GoRoute(
        path: Pages.initial.toPath(),
        name: Pages.initial.toPathName(),
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const InitialPage(),
        ),
        routes: [
          GoRoute(
            path: Pages.chooseRole.toPath(isSubRoute: true),
            name: Pages.chooseRole.toPathName(),
            pageBuilder: (context, state) => MaterialPage(
              key: state.pageKey,
              child: const ChoseRolePage(),
            ),
            routes: [
              GoRoute(
                path: Pages.signUp.toPath(isSubRoute: true),
                name: Pages.signUp.toPathName(),
                pageBuilder: (context, state) => MaterialPage(
                  key: state.pageKey,
                  child: const SignUpPage(),
                ),
                routes: [
                  GoRoute(
                    path:
                        Pages.signUpThemeAndCondition.toPath(isSubRoute: true),
                    name: Pages.signUpThemeAndCondition.toPathName(),
                    pageBuilder: (context, state) => MaterialPage(
                      key: state.pageKey,
                      //TODO: replace the placeholder with actual page
                      child: const Placeholder(),
                    ),
                  ),
                  GoRoute(
                    path: Pages.signUpPrivacyPolicy.toPath(isSubRoute: true),
                    name: Pages.signUpPrivacyPolicy.toPathName(),
                    pageBuilder: (context, state) => MaterialPage(
                      key: state.pageKey,
                      //TODO: replace the placeholder with actual page
                      child: const Placeholder(),
                    ),
                  ),
                ],
              ),
              GoRoute(
                path: Pages.signIn.toPath(isSubRoute: true),
                name: Pages.signIn.toPathName(),
                pageBuilder: (context, state) => MaterialPage(
                  key: state.pageKey,
                  child: const SignInPage(),
                ),
                routes: [
                  GoRoute(
                    path: Pages.forgotPassword.toPath(isSubRoute: true),
                    name: Pages.forgotPassword.toPathName(),
                    pageBuilder: (context, state) => MaterialPage(
                      key: state.pageKey,
                      child: const ForgotPasswordPage(),
                    ),
                    routes: [
                      GoRoute(
                        path: Pages.forgotPasswordSuccess
                            .toPath(isSubRoute: true),
                        name: Pages.forgotPasswordSuccess.toPathName(),
                        pageBuilder: (context, state) => MaterialPage(
                          key: state.pageKey,
                          child: const ForgotPasswordSuccessPage(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: Pages.verification.toPath(),
        name: Pages.verification.toPathName(),
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const VerificationPage(),
        ),
      ),
      GoRoute(
        path: Pages.completeProfile.toPath(),
        name: Pages.completeProfile.toPathName(),
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const CompleteProfilePage(),
        ),
      ),
      GoRoute(
        path: Pages.tutorials.toPath(),
        name: Pages.tutorials.toPathName(),
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const TutorialPage(),
        ),
      ),
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => ShellController(
          state: state,
          child: child,
        ),
        routes: [
          GoRoute(
            path: Pages.home.toPath(pathPrefix: _appStates.homePrefix),
            name: Pages.home.toPathName(),
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: Scaffold(
                appBar: AppBar(
                  title: const Text('Home'),
                ),
                body: const Center(
                  child: Text('Home Page'),
                ),
              ),
            ),
          ),
          GoRoute(
            path: Pages.myJobs.toPath(pathPrefix: _appStates.homePrefix),
            name: Pages.myJobs.toPathName(),
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: Scaffold(
                appBar: AppBar(
                  title: const Text('My Jobs'),
                ),
                body: const Center(
                  child: Text('My Jobs Page'),
                ),
              ),
            ),
          ),
          GoRoute(
            path: Pages.notification.toPath(pathPrefix: _appStates.homePrefix),
            name: Pages.notification.toPathName(),
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: Scaffold(
                appBar: AppBar(
                  title: const Text('Notification'),
                ),
                body: const Center(
                  child: Text('Notification Page'),
                ),
              ),
            ),
          ),
          GoRoute(
            path: Pages.more.toPath(pathPrefix: _appStates.homePrefix),
            name: Pages.more.toPathName(),
            pageBuilder: (context, state) => NoTransitionPage(
              key: state.pageKey,
              child: const MorePge(),
            ),
          ),
        ],
      ),
    ],
    redirect: (context, state) async {
      final configuration = _goRouter.routeInformationParser.configuration;
      final splashPath = configuration.namedLocation(Pages.splash.toPathName());
      final initialPath =
          configuration.namedLocation(Pages.initial.toPathName());
      final verificationPath =
          configuration.namedLocation(Pages.verification.toPathName());
      final completeProfilePath =
          configuration.namedLocation(Pages.completeProfile.toPathName());
      final tutorialsPath =
          configuration.namedLocation(Pages.tutorials.toPathName());
      final homePath = configuration.namedLocation(Pages.myJobs.toPathName());

      final isInitialized = _appStates.isInitialized;
      final isSignIn = _appStates.isLogin;
      final isCodeVerified = _appStates.isCodeVerified;
      final isProfileCompleted = _appStates.isProfileCompleted;
      final isTutorialShown = _appStates.isTutorialShown;

      final isGoingToSplash = state.matchedLocation == splashPath;
      final isGoingToInitial = state.matchedLocation.startsWith(initialPath);
      final isGoingToVerification = state.matchedLocation == verificationPath;
      final isGoingToCompleteProfile =
          state.matchedLocation == completeProfilePath;
      final isGoingToTutorials = state.matchedLocation == tutorialsPath;
      final isGoingToHome =
          state.matchedLocation.startsWith(_appStates.homePrefix);

      if (!isInitialized && !isGoingToSplash) {
        return splashPath;
      }
      if (isInitialized && !isSignIn && !isGoingToInitial) {
        return initialPath;
      }
      if (isInitialized &&
          isSignIn &&
          !isCodeVerified &&
          !isGoingToVerification) {
        return verificationPath;
      }
      if (isInitialized &&
          isSignIn &&
          isCodeVerified &&
          !isProfileCompleted &&
          !isGoingToCompleteProfile) {
        return completeProfilePath;
      }
      if (isInitialized &&
          isSignIn &&
          isCodeVerified &&
          isProfileCompleted &&
          !isTutorialShown &&
          !isGoingToTutorials) {
        return tutorialsPath;
      }
      if (isInitialized &&
          isSignIn &&
          isCodeVerified &&
          isProfileCompleted &&
          isTutorialShown &&
          !isGoingToHome) {
        return homePath;
      }
      return null;
    },
  );
}
