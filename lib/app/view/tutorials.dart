import 'package:flutter_showcase/app/app.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

class TutorialPage extends StatefulWidget {
  const TutorialPage({super.key});

  @override
  State<TutorialPage> createState() => _TutorialPageState();
}

class _TutorialPageState extends State<TutorialPage> {
  late PageController pageController;
  int _currentIndex = 0;

  final List<Map<String, dynamic>> _pages = [
    {
      'title': 'Tutorial Title Goes Here',
      'description':
          "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text.",
      'features': [
        {
          'title': 'Tutorial Title 1',
          'description': 'Feature 1 description',
        },
        {
          'title': 'Tutorial Title 2',
          'description': 'Feature 2 description',
        },
        {
          'title': 'Tutorial Title 3',
          'description': 'Feature 3 description',
        },
      ],
    },
    {
      'title': 'Tutorial Title Goes Here',
      'description':
          "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text.",
      'features': [
        {
          'title': 'Tutorial Title 1',
          'description': 'Feature 1 description',
        },
        {
          'title': 'Tutorial Title 2',
          'description': 'Feature 2 description',
        },
        {
          'title': 'Tutorial Title 3',
          'description': 'Feature 3 description',
        },
      ],
    },
    {
      'title': 'Tutorial Title Goes Here',
      'description':
          "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text.",
      'features': [
        {
          'title': 'Tutorial Title 1',
          'description': 'Feature 1 description',
        },
        {
          'title': 'Tutorial Title 2',
          'description': 'Feature 2 description',
        },
        {
          'title': 'Tutorial Title 3',
          'description': 'Feature 3 description',
        },
      ],
    },
    {
      'title': 'Tutorial Title Goes Here',
      'description':
          "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text.",
      'features': [
        {
          'title': 'Tutorial Title 1',
          'description': 'Feature 1 description',
        },
        {
          'title': 'Tutorial Title 2',
          'description': 'Feature 2 description',
        },
        {
          'title': 'Tutorial Title 3',
          'description': 'Feature 3 description',
        },
      ],
    },
    {
      'title': 'Tutorial Title Goes Here',
      'description':
          "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text.",
      'features': [
        {
          'title': 'Tutorial Title 1',
          'description': 'Feature 1 description',
        },
        {
          'title': 'Tutorial Title 2',
          'description': 'Feature 2 description',
        },
        {
          'title': 'Tutorial Title 3',
          'description': 'Feature 3 description',
        },
      ],
    },
    {
      'title': 'Tutorial Title Goes Here',
      'description':
          "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text.",
      'features': [
        {
          'title': 'Tutorial Title 1',
          'description': 'Feature 1 description',
        },
        {
          'title': 'Tutorial Title 2',
          'description': 'Feature 2 description',
        },
        {
          'title': 'Tutorial Title 3',
          'description': 'Feature 3 description',
        },
      ],
    },
  ];

  @override
  void initState() {
    pageController = PageController(initialPage: _currentIndex);
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body: Column(
        children: [
          const RelativeGap(mainAxisExtent: 0.18),
          Expanded(
            child: PageView.builder(
              controller: pageController,
              itemCount: _pages.length,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            offset: Offset(0, 15),
                            blurRadius: 30,
                            spreadRadius: 0,
                            color: Color.fromRGBO(0, 0, 0, 0.1),
                          ),
                        ],
                        color: Theme.of(context).colorScheme.onSecondary,
                      ),
                      padding: const EdgeInsets.all(30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ...List.generate(
                            (_pages[index]['features'] as List<dynamic>).length,
                            (index) => Container(
                              margin: const EdgeInsets.only(bottom: 9.0),
                              decoration: common_border_dec(
                                borderRadius: 8.0,
                                borderColor:
                                    Theme.of(context).colorScheme.secondary,
                                boxShadow: const BoxShadow(
                                  offset: Offset(0, 6),
                                  blurRadius: 25,
                                  spreadRadius: 0,
                                  color: Color.fromRGBO(0, 0, 0, 0.25),
                                ),
                                borderWidth: 0.5,
                              ),
                              child: ListTile(
                                leading: Transform.rotate(
                                  angle: 0.585398,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .secondary,
                                      shape: BoxShape.circle,
                                    ),
                                    padding: const EdgeInsets.all(10.0),
                                    child: Icon(
                                      Icons.notifications_active_rounded,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                      size: 25,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  (_pages[index]['features']
                                          as List<Map>)[index]['title']
                                      .toString(),
                                ),
                                subtitle: Text(
                                  (_pages[index]['features']
                                          as List<Map>)[index]['description']
                                      .toString(),
                                ),
                              ),
                            ),
                          ),
                          const RelativeGap(mainAxisExtent: 0.06),
                          Text(
                            _pages[index]['title'].toString(),
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const Gap(16),
                          Text(
                            _pages[index]['description'].toString(),
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const Gap(24),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: buildImageIndicatorWidget(),
                ),
                TextButton(
                  onPressed: () {
                    GetIt.I<AppStates>().isTutorialShown = true;
                  },
                  child: Text(
                    'Skip',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSecondary,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const RelativeGap(mainAxisExtent: 0.19),
        ],
      ),
    );
  }

  ///indicator
  List<Widget> buildImageIndicatorWidget() {
    List<Widget> list = [];
    for (int i = 0; i < 6; i++) {
      list.add(i == _currentIndex ? _indicator(true) : _indicator(false));
    }
    return list;
  }

  Widget _indicator(bool isActive) {
    return isActive
        ? AnimatedContainer(
            duration: const Duration(
              milliseconds: 10,
            ),
            margin: const EdgeInsets.symmetric(horizontal: 5),
            height: 10.0,
            width: 10.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.onSecondary,
            ),
          )
        : AnimatedContainer(
            duration: const Duration(
              milliseconds: 10,
            ),
            margin: const EdgeInsets.symmetric(horizontal: 5),
            height: 8.0,
            width: 8.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).colorScheme.onSecondary.withOpacity(0.4),
            ),
          );
  }
}
