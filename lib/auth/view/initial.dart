import 'package:flutter_showcase/app/app.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

class InitialPage extends StatefulWidget {
  const InitialPage({super.key});

  @override
  State<InitialPage> createState() => _InitialPageState();
}

class _InitialPageState extends State<InitialPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ExtendedColumn(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const RelativeGap(mainAxisExtent: 0.25),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 48, vertical: 16),
            child: AppLogo(aspectRatio: 16 / 5.5),
          ),
          const RelativeGap(mainAxisExtent: 0.07),
          ElevatedButton(
            onPressed: () {
              Pages.chooseRole.go(context);
            },
            child: const Text('Sign Up '),
          ),
          const Spacer(),
          Text(
            'Explore as Guest',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          const Gap(26),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Already have an account?'),
              TextButton(
                onPressed: () {
                  Pages.signIn.push(context);
                },
                child: Text(
                  'Sign In',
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
    );
  }
}
