import 'dart:async';

import 'package:flutter_showcase/auth/auth.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

class MorePge extends StatefulWidget {
  const MorePge({super.key});

  @override
  State<MorePge> createState() => _MorePgeState();
}

class _MorePgeState extends State<MorePge> {
  final AuthService _authService = GetIt.instance<AuthService>();

  /// Stream subscription for monitoring changes in the authentication state.
  late StreamSubscription<AuthState> _authStateSubscription;

  /// Initializes the state of the widget.
  /// Subscribes to the authentication state changes and calls the [onAuthStateChanged] method.
  @override
  void initState() {
    _authStateSubscription =
        _authService.onAuthStateChanges.listen(onAuthStateChanged);
    super.initState();
  }

  /// Callback function that is called when the authentication state changes.
  /// Shows an adaptive dialog with an error message if the authentication fails.
  /// The error message is obtained from the [AuthState] object.
  /// The dialog is dismissed when the user taps the 'OK' button.
  Future<void> onAuthStateChanged(AuthState state) async {
    if (state is AuthCodeVerificationFailed && mounted) {
      await appAdaptiveDialog(
        title: 'Incorrect Verification Code',
        content: state.message,
        context: context,
      );
    } else if (state is AuthCodeResendFailed) {
      await appAdaptiveDialog(
        title: 'Error',
        content: state.message,
        context: context,
      );
    } else if (state is AuthFailed && mounted) {
      await appAdaptiveDialog(
        title: 'Log Out Failed',
        content: state.message,
        context: context,
      );
    }
  }

  @override
  void dispose() {
    _authStateSubscription.cancel();
    super.dispose();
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
              title: const Text('More'),
              actions: [
                TextButton(
                  onPressed: () async {
                    await _authService.logout();
                  },
                  child: const Text('Log Out'),
                ),
              ],
            ),
            body: const Center(
              child: Text('More Page'),
            ),
          ),
        );
      },
    );
  }
}
