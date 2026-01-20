import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:workdone/core/go_router.dart';
import 'package:workdone/core/constants/colors.dart';
import 'package:workdone/screens/main/bottom_nav_controller.dart';

import 'controllers/user_controller.dart';
import 'core/locator.dart';
import 'firebase_options.dart';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)..maxConnectionsPerHost = 5;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp])
      .then((_) async {
  await dotenv.load(fileName: ".env");
  setupLocator();
    HttpOverrides.global = MyHttpOverrides();
    runApp(const Main());
  });
}

class Main extends StatefulWidget {
  const Main({super.key});

  @override
  State<Main> createState() => _MainState();
}

class _MainState extends State<Main> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
            lazy: true, create: (_) => BottomNavController()),
        ChangeNotifierProvider(lazy: true, create: (_) => UserController()),
      ],
      child: Consumer<UserController>(
        builder: (BuildContext context, value, Widget? child) {
          return MaterialApp.router(
            theme: theme,
            routerConfig: appRouter,
            title: 'Workdone',
            debugShowCheckedModeBanner: !kReleaseMode,
          );
        },
      ),
    );
  }
}

var theme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primaryBrand,
    primary: AppColors.primaryBrand,
  ),
  useMaterial3: true,
  fontFamily: 'Quicksand',
  brightness: Brightness.light,
  textTheme: const TextTheme(
    displayLarge: TextStyle(fontSize: 57),
    displayMedium: TextStyle(fontSize: 45),
    displaySmall: TextStyle(fontSize: 36),
    headlineLarge: TextStyle(fontSize: 32),
    headlineMedium: TextStyle(fontSize: 28),
    headlineSmall: TextStyle(fontSize: 24),
    titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
    bodyLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
    bodyMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
    bodySmall: TextStyle(fontSize: 11, fontWeight: FontWeight.normal),
    labelLarge: TextStyle(fontSize: 16),
    labelMedium: TextStyle(fontSize: 14),
    labelSmall: TextStyle(fontSize: 12),
  ),
);

