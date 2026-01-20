import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'package:workdone/screens/main/bottom_nav_controller.dart';
import 'package:workdone/screens/quick_menu/quick_menu_screen.dart';
import 'package:workdone/screens/timetable/timetable_screen.dart';
import 'package:workdone/values/app_colors.dart';
import 'package:provider/provider.dart';

import '../../widgets/skool_bottom_navigation.dart';
import '../home/home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentTab = 0;

  final PageStorageBucket bucket = PageStorageBucket();

  Widget currentScreen = const HomeScreen();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => BottomNavController(),
      child: Consumer<BottomNavController>(builder: (context, model, child) {
        return Scaffold(
          backgroundColor: AppColors.primaryColor,
          body: PageStorage(
            bucket: bucket,
            child: currentScreen,
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          floatingActionButton: Container(
            margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 75),
            child: CustomBottomNavigation(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              animationDuration: const Duration(milliseconds: 350),
              selectedItemOverlayColor: AppColors.secondaryColor,
              backgroundColor: AppColors.primaryColor,
              selectedIndex: currentTab,
              onItemSelected: (index) {
                setState(() => currentTab = index);
                if (index == 0) {
                  currentScreen = const HomeScreen();
                } else {
                  currentScreen = const QuickMenuScreen();
                }
              },
              items: <CustomBottomNavigationBarItem>[
                CustomBottomNavigationBarItem(
                    title: "Home",
                    icon: const Icon(LucideIcons.home, size: 20),
                    activeIcon: const Icon(LucideIcons.home, size: 20),
                    activeColor: Colors.white,
                    inactiveColor: Colors.black),
                CustomBottomNavigationBarItem(
                    title: "Integrate",
                    icon: const Icon(LucideIcons.settings, size: 20),
                    activeIcon: const Icon(LucideIcons.settings, size: 20),
                    activeColor: Colors.white,
                    inactiveColor: Colors.black),
              ],
            ),
          ),
        );
      }),
    );
  }
}
