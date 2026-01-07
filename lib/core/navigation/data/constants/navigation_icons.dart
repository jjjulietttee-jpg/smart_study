import 'package:flutter/material.dart';
import 'navigation_constants.dart';

class NavigationIcons {
  NavigationIcons._();

  static const IconData home = Icons.home;
  static const IconData quiz = Icons.quiz;
  static const IconData results = Icons.assessment;
  
  // Subject icons
  static const IconData math = Icons.calculate;
  static const IconData physics = Icons.science;
  static const IconData chemistry = Icons.eco;
  
  static IconData getIconByRoute(String route) {
    if (route == NavigationConstants.home || route.startsWith('/home')) {
      return home;
    } else if (route.startsWith(NavigationConstants.quiz)) {
      return quiz;
    } else if (route == NavigationConstants.profile) {
      return Icons.person;
    } else if (route == NavigationConstants.results) {
      return results;
    }
    return home;
  }
}

