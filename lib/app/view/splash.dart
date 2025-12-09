import 'package:flutter_showcase/app/app.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) => init());
    super.initState();
  }

  /// Initializes the application by delaying for 2 seconds
  /// and setting the `isInitialized` property of `AppStates` to true.
  Future<void> init() async {
    FlutterNativeSplash.remove();
    await Future.delayed(const Duration(seconds: 2), () {});
    await GetIt.instance<AppStates>().onAppStart();
    GetIt.instance<AppStates>().isInitialized = true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: AppLogo(aspectRatio: 0.3),
        ),
      ),
    );
  }
}
