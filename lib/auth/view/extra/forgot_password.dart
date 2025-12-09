import 'dart:async';

import 'package:flutter_showcase/auth/auth.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final TextEditingController _emailController;
  final AuthService authService = GetIt.instance<AuthService>();

  /// Stream subscription for monitoring changes in the authentication state.
  late StreamSubscription<AuthState> _authStateSubscription;
  @override
  void initState() {
    _emailController = TextEditingController();
    _authStateSubscription =
        authService.onAuthStateChanges.listen(onAuthStateChanged);
    super.initState();
  }

  /// Callback function that is called when the authentication state changes.
  /// Shows an adaptive dialog with an error message if the authentication fails.
  /// The error message is obtained from the [AuthState] object.
  /// The dialog is dismissed when the user taps the 'OK' button.
  Future<void> onAuthStateChanged(AuthState state) async {
    if (state is AuthForgotPasswordSubmitFailed && mounted) {
      await appAdaptiveDialog(
        context: context,
        title: 'Request Failed',
        content: state.message,
      );
    } else if (state is AuthForgotPasswordSubmitSuccess) {
      await appAdaptiveDialog(
        context: context,
        title: 'Success',
        content: 'A password reset email will be sent to you in a moment.',
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _authStateSubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: authService.onAuthStateChanges,
      builder: (context, snapshot) {
        return AbsorbPointer(
          absorbing: snapshot.data is AuthLoading,
          child: Scaffold(
            appBar: AppBar(
              title: const Text('Forgot Password'),
            ),
            body: Form(
              key: _formKey,
              child: ExtendedColumn(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const RelativeGap(mainAxisExtent: 0.04),
                  Text(
                    'Enter your registered email address below \nand we’ll send you a password reset email',
                    // textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const Gap(16),
                  CommonTextFormField(
                    keyboardType: TextInputType.emailAddress,
                    controller: _emailController,
                    title: 'Email',
                    hintText: 'me@example.com',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!EmailValidator.validate(value)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const Gap(24),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        Pages.forgotPasswordSuccess.push(context);
                        //Will be an API call
                        // authService
                        //     .forgotPassword(_emailController.text.trim());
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
                      return const Text('Submit');
                    }),
                  ),
                  const RelativeGap(mainAxisExtent: 0.04),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
