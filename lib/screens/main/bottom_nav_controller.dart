import 'package:flutter/material.dart';
import 'package:workdone/controllers/connectivity_controller.dart';

enum BottomNavType { home, quickMenu, timetable }

class BottomNavController extends ConnectivityController {

  int _currentIndex = 0;
  late PageController pageController;

  int get currentIndex => _currentIndex;

  void updateIndex(BottomNavType index) {
    switch (index) {
      case BottomNavType.home:
        _currentIndex = 0;
        break;
      case BottomNavType.quickMenu:
        _currentIndex = 1;
        break;
      case BottomNavType.timetable:
        _currentIndex = 2;
        break;
    }

    pageController.animateToPage(
      _currentIndex,
      curve: Curves.ease,
      duration: const Duration(milliseconds: 300),
    );

    notifyListeners();
  }
}