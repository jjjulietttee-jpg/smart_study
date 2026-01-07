import '../../data/constants/bottom_navigation_constants.dart';

class NavigationUtils {
  NavigationUtils._();

  static int getCurrentIndex(String currentLocation) {
    for (int i = 0; i < BottomNavigationConstants.navigationItems.length; i++) {
      final route = BottomNavigationConstants.navigationItems[i].route;
      if (route == currentLocation ||
          (route == '/quiz' && currentLocation.startsWith('/quiz'))) {
        return i;
      }
    }
    return 0;
  }
}
