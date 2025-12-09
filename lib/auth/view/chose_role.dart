import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

class ChoseRolePage extends StatefulWidget {
  const ChoseRolePage({super.key});

  @override
  State<ChoseRolePage> createState() => _ChoseRolePageState();
}

class _ChoseRolePageState extends State<ChoseRolePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // RelativeGap(mainAxisExtent: 0.1),
              Text(
                'I am a',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const Gap(16),
              InkWell(
                onTap: () {
                  Pages.signUp.go(context);
                },
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        SvgPicture.asset(
                          AppImages.icDeliverPartner,
                          fit: BoxFit.fill,
                        ),
                        const Gap(16),
                        Text(
                          'Delivery Partner',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        const Gap(16),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 33.0),
                          child: Text(
                            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor ut labore et dolore magna aliqua.',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimary
                                      .withOpacity(0.8),
                                ),
                          ),
                        ),
                        const Gap(10),
                      ],
                    ),
                  ),
                ),
              ),
              const Gap(16),
              InkWell(
                onTap: () {
                  Pages.signUp.go(context);
                },
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        // const Placeholder(
                        //   fallbackWidth: 308,
                        //   fallbackHeight: 227,
                        // ),
                        SvgPicture.asset(
                          AppImages.icCustomer,
                          fit: BoxFit.fill,
                        ),
                        const Gap(16),
                        Text(
                          'Customer',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        const Gap(16),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 33.0),
                          child: Text(
                            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor ut labore et dolore magna aliqua.',
                            textAlign: TextAlign.center,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimary
                                      .withOpacity(0.8),
                                ),
                          ),
                        ),
                        const Gap(10),
                      ],
                    ),
                  ),
                ),
              ),
              const RelativeGap(mainAxisExtent: 0.04),
            ],
          ),
        ),
      ),
    );
  }
}
