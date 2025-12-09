import 'dart:async';

import 'package:flutter_showcase/auth/auth.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';

class VerificationPage extends StatefulWidget {
  const VerificationPage({super.key});

  @override
  State<VerificationPage> createState() => _VerificationPageState();
}

class _VerificationPageState extends State<VerificationPage> {
  late final TextEditingController _pinPutController;

  final AuthService _authService = GetIt.instance<AuthService>();

  /// Stream subscription for monitoring changes in the authentication state.
  late StreamSubscription<AuthState> _authStateSubscription;

  /// Initializes the state of the widget.
  /// Subscribes to the authentication state changes and calls the [onAuthStateChanged] method.
  @override
  void initState() {
    _pinPutController = TextEditingController();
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
    _pinPutController.dispose();
    _authStateSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 48,
      height: 48,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w500,
          ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSecondary,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
    );
    final focusedPinTheme = defaultPinTheme.copyWith(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSecondary,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
    );
    final submittedPinTheme = defaultPinTheme.copyWith(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.onSecondary,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
    );
    return StreamBuilder(
      stream: _authService.onAuthStateChanges,
      builder: (context, snapshot) {
        return AbsorbPointer(
          absorbing: snapshot.data is AuthLoading,
          child: Scaffold(
            appBar: AppBar(
              title: const Text('Verification'),
              actions: [
                TextButton(
                  onPressed: () async {
                    await _authService.logout();
                  },
                  child: const Text('Log Out'),
                ),
              ],
            ),
            body: ExtendedColumn(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const RelativeGap(mainAxisExtent: 0.04),
                Text(
                  'Please enter your\n verification code',
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const Gap(16),
                Text(
                  'The verification code has been sent to sample@mail.com',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onPrimary
                            .withOpacity(0.7),
                      ),
                  textAlign: TextAlign.center,
                ),
                const Gap(34),
                Pinput(
                  controller: _pinPutController,
                  defaultPinTheme: defaultPinTheme,
                  focusedPinTheme: focusedPinTheme,
                  submittedPinTheme: submittedPinTheme,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                ),
                const Gap(40),
                ElevatedButton(
                  onPressed: () async {
                    if (_pinPutController.text.isNotEmpty) {
                      await _authService.verify(_pinPutController.text);
                    }
                  },
                  child: Builder(builder: (context) {
                    if (snapshot.data is AuthLoading) {
                      return SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Theme.of(context).primaryColor,
                          ),
                        ),
                      );
                    }
                    return const Text('Next');
                  }),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Didn’t receive the verification code?'),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Resend',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                      ),
                    ),
                  ],
                ),
                const RelativeGap(mainAxisExtent: 0.04),
              ],
            ),
          ),
        );
      },
    );
  }
}
