import '../models/navigation_item.dart';
import 'navigation_constants.dart';
import 'navigation_labels.dart';

class BottomNavigationConstants {
  BottomNavigationConstants._();

  static const List<NavigationItem> navigationItems = [
    NavigationItem(
      iconPath: '',
      label: NavigationLabels.home,
      route: NavigationConstants.home,
    ),
    NavigationItem(
      iconPath: '',
      label: 'Study',
      route: NavigationConstants.quiz,
    ),
    NavigationItem(
      iconPath: '',
      label: NavigationLabels.profile,
      route: NavigationConstants.profile,
    ),
  ];
}
