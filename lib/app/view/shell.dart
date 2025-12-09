import 'package:flutter_showcase/app/app.dart';
import 'package:flutter_showcase/utils/utils.dart';
import 'package:flutter/material.dart';

class ShellController extends StatelessWidget {
  const ShellController({required this.child, required this.state, super.key});
  final Widget child;
  final GoRouterState state;

  int get currentIndex {
    final currentLocation = state.matchedLocation;
    final prefix = GetIt.I<AppStates>().homePrefix;
    if (currentLocation.startsWith(Pages.myJobs.toPath(pathPrefix: prefix))) {
      return 0;
    } else if (currentLocation
        .startsWith(Pages.notification.toPath(pathPrefix: prefix))) {
      return 1;
    } else if (currentLocation
        .startsWith(Pages.more.toPath(pathPrefix: prefix))) {
      return 2;
    }
    // else if (currentLocation
    //     .startsWith(Pages.more.toPath(pathPrefix: prefix))) {
    //   return 3;
    // }
    else {
      return 0;
    }
  }

  void onNavigate(BuildContext context, int index) {
    switch (index) {
      case 0:
        Pages.myJobs.go(context);
      case 1:
        Pages.notification.go(context);
      case 2:
        Pages.more.go(context);
      // case 3:
      //   Pages.more.go(context);
      default:
        Pages.myJobs.go(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(24.0),
          topLeft: Radius.circular(24.0),
        ),
        child: BottomNavigationBar(
          currentIndex: currentIndex,
          onTap: (index) => onNavigate(context, index),
          items: const [
            // BottomNavigationBarItem(
            //   label: 'Home',
            //   icon: Icon(Icons.home),
            // ),
            BottomNavigationBarItem(
              label: 'My Jobs',
              icon: Icon(Icons.local_shipping),
            ),
            BottomNavigationBarItem(
              label: 'Notifications',
              icon: Icon(Icons.notifications),
            ),
            BottomNavigationBarItem(
              label: 'More',
              icon: Icon(Icons.more_vert),
            ),
          ],
        ),
      ),
    );
  }
}
