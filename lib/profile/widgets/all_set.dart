import 'package:flutter_showcase/auth/auth.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

class StartExploring extends StatefulWidget {
  final PageController pageController;
  const StartExploring({super.key, required this.pageController});

  @override
  State<StartExploring> createState() => _StartExploringState();
}

class _StartExploringState extends State<StartExploring> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const RelativeGap(mainAxisExtent: 0.025),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                SvgPicture.asset(
                  AppImages.icStartExploring,
                  fit: BoxFit.fill,
                ),
                const Gap(16),
                Text(
                  'You’re all set',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Gap(16),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 33.0),
                  child: Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor ut labore et dolore magna aliqua.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context)
                              .colorScheme
                              .onPrimary
                              .withOpacity(0.8),
                        ),
                  ),
                ),
                const Gap(16),
                ElevatedButton(
                  onPressed: () async {
                    await GetIt.I<AuthService>().refreshSession();
                  },
                  child: const Text('Explore'),
                ),
                const Gap(10),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
