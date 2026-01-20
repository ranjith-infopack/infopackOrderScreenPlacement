import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '/controllers/user_controller.dart';
import '/core/router.dart';
import '/values/app_colors.dart';
import 'package:open_store/open_store.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

enum AppUpdateType { none, soft, hard }

class AppUpdateScreen extends StatefulWidget {
  final AppUpdateType type;

  const AppUpdateScreen(this.type, {super.key});

  @override
  AppUpdateScreenState createState() => AppUpdateScreenState();
}

class AppUpdateScreenState extends State<AppUpdateScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.max,
            children: <Widget>[
              SvgPicture.asset(
                'assets/images/updateAppBackground.svg',
                height: 100,
              ),
              const SizedBox(height: 36.0),
              const Text(
                'Time to update',
                style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24.0),
              TextButton(
                style: ButtonStyle(
                  backgroundColor:
                      WidgetStateProperty.all(AppColors.primaryColor),
                  foregroundColor: WidgetStateProperty.all(AppColors.white),
                  padding: WidgetStateProperty.all(
                      const EdgeInsets.symmetric(horizontal: 16.0)),
                ),
                onPressed: navigateToPlayOrAppStore,
                child: const Text('UPDATE'),
              ),
              // if (widget.type == AppUpdateType.soft)
              Column(
                children: <Widget>[
                  const SizedBox(height: 8.0),
                  InkWell(
                    onTap: () => _handleNextRoute(),
                    child: const Text(
                      'skip',
                      style: TextStyle(color: AppColors.blueGrey),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 72.0),
            ],
          ),
        ),
      ),
    );
  }

  void navigateToPlayOrAppStore() {
    OpenStore.instance.open(
      // appStoreId: '',
      androidAppBundleId: 'co.pankhuri.bdapp',
    );
  }

  void _handleNextRoute() {
    if (Provider.of<UserController>(context).isGuest) {
      context.go(RoutePath.login);
    } else {
      context.go(RoutePath.home);
    }
  }
}
