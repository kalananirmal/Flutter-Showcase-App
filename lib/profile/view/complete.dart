import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_showcase/auth/auth.dart';
import 'package:flutter_showcase/profile/profile.dart';
import 'package:flutter_showcase/utils/utils.dart';

class CompleteProfilePage extends StatefulWidget {
  const CompleteProfilePage({super.key});

  @override
  State<CompleteProfilePage> createState() => _CompleteProfilePageState();
}

class _CompleteProfilePageState extends State<CompleteProfilePage> {
  final AuthService _authService = GetIt.instance<AuthService>();

  /// Stream subscription for monitoring changes in the authentication state.
  late StreamSubscription<AuthState> _authStateSubscription;
  late PageController _pageController;
  int _selectedPageIndex = 0;

  @override
  void initState() {
    _authStateSubscription =
        _authService.onAuthStateChanges.listen(onAuthStateChanged);
    _pageController = PageController(initialPage: _selectedPageIndex);
    super.initState();
  }

  /// Callback function that is called when the authentication state changes.
  /// Shows an adaptive dialog with an error message if the authentication fails.
  /// The error message is obtained from the [AuthState] object.
  /// The dialog is dismissed when the user taps the 'OK' button.
  Future<void> onAuthStateChanged(AuthState state) async {
    if (state is AuthFailed && mounted) {
      appAdaptiveDialog(
        context: context,
        title: 'Log Out Failed',
        content: state.message,
      );
    }
  }

  @override
  void dispose() {
    _authStateSubscription.cancel();
    _pageController.dispose();
    super.dispose();
  }

  String getTitle(int pageIndex) {
    switch (pageIndex) {
      case 0:
        return 'Welcome';
      case 1:
        return 'Upload Your Profile Photo';
      default:
        return 'Start Exploring';
    }
  }

  String getPageDescription(int pageIndex) {
    switch (pageIndex) {
      case 0:
        return 'Tell us about yourself';
      case 1:
        return 'Add a personal touch to your profile by \nuploading a photo.';
      default:
        return '';
    }
  }

  Widget? getAppBarLeading() {
    switch (_selectedPageIndex) {
      case 0:
        return const SizedBox();
      default:
        return IconButton(
          onPressed: () {
            _pageController.previousPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          },
          icon: Icon(
            Platform.isIOS ? Icons.arrow_back_ios_new : Icons.arrow_back,
          ),
        );
    }
  }

  List<Widget> getAppBarActions() {
    switch (_selectedPageIndex) {
      case 0:
        return [
          TextButton(
            onPressed: () {
              appAdaptiveDialog(
                context: context,
                title: 'Info',
                content: 'Are you sure you want to logout of your account?',
                cancelText: 'Cancel',
                confirmText: 'Log Out',
                onConfirm: () async {
                  await _authService.logout();
                },
              );
            },
            child: const Text('Log Out'),
          ),
        ];
      case 1:
        return [
          TextButton(
            onPressed: () {
              _pageController.nextPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            child: const Text('Skip'),
          ),
        ];
      case 2:
        return [];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: _authService.onAuthStateChanges,
      builder: (context, snapshot) {
        return AbsorbPointer(
          absorbing: snapshot.data is AuthLoading,
          child: Scaffold(
            appBar: AppBar(
              leading: getAppBarLeading(),
              actions: getAppBarActions(),
            ),
            body: Builder(builder: (context) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const RelativeGap(mainAxisExtent: 0.035),
                    Text(
                      getTitle(_selectedPageIndex),
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const Gap(16),
                    StepIndicatorWidget(
                      currentStep: _selectedPageIndex,
                      totalSteps: 3,
                    ),
                    const Gap(16),
                    Text(
                      getPageDescription(_selectedPageIndex),
                      style: _selectedPageIndex == 0
                          ? Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onPrimary
                                    .withOpacity(0.55),
                              )
                          : Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onPrimary
                                    .withOpacity(0.55),
                              ),
                    ),
                    Expanded(
                      child: PageView(
                        physics: const NeverScrollableScrollPhysics(),
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState(() {
                            _selectedPageIndex = index;
                          });
                        },
                        children: [
                          ProfileDetails(pageController: _pageController),
                          UploadProfile(pageController: _pageController),
                          StartExploring(pageController: _pageController),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        );
      },
    );
  }
}
