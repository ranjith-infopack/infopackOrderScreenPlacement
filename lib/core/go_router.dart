import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:workdone/screens/app_update/app_update_screen.dart';
import 'package:workdone/screens/enquiry_detail/enquiry_detail_screen.dart';
import 'package:workdone/screens/home/home_screen.dart';
import 'package:workdone/features/auth/login_screen.dart';
import 'package:workdone/screens/main/main_screen.dart';
import 'package:workdone/screens/offline/offline_screen.dart';
import 'package:workdone/screens/quick_menu/quick_menu_screen.dart';
import 'package:workdone/screens/signup/signup_screen.dart';
import 'package:workdone/screens/splash/splash_screen.dart';
import 'package:workdone/screens/webview/webview_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/main',
      builder: (context, state) => const MainScreen(),
    ),
    GoRoute(
      path: '/offline',
      builder: (context, state) => const OfflineScreen(),
    ),
    GoRoute(
      path: '/appUpdate',
      builder: (context, state) {
        final args = state.extra as AppUpdateType?;
        if (args == null)
          return const Scaffold(body: Center(child: Text('No update info')));
        return AppUpdateScreen(args);
      },
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/webView',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>?;
        if (args == null || args['url'] == null) {
          return const Scaffold(body: Center(child: Text('No URL provided')));
        }
        return Webview(
          url: args['url'],
          subscriptionModel: args['subscription'],
          title: args['title'],
        );
      },
    ),
    GoRoute(
      path: '/enquiry',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>?;
        if (args == null || args['enquiry'] == null) {
          return const Scaffold(
              body: Center(child: Text('No enquiry provided')));
        }
        return EnquiryDetailScreen(args['enquiry']);
      },
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) {
        return const QuickMenuScreen();
      },
    ),
    // OAuth callback route (/?code=...)
    GoRoute(
      path: '/:query',
      builder: (context, state) {
        // This will match /?code=... and similar
        // Just return a blank widget for OAuth plugin to handle
        return const SizedBox.shrink();
      },
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(child: Text('No path for \\${state.uri.toString()}')),
  ),
);
