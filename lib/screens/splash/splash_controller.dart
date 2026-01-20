import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:workdone/core/router.dart';
import 'package:workdone/screens/app_update/app_update_screen.dart';
import 'package:workdone/controllers/connectivity_controller.dart';
import 'package:workdone/models/hard_update.dart';
import 'package:workdone/response_handlers/setup_response.dart';
import 'package:go_router/go_router.dart';

class SplashController extends ConnectivityController {
  bool isApiLoading = false;
  BuildContext context;

  SplashController(this.context) {
    setup();
    loadFcmToken();
  }

  Future loadFcmToken() async {
    await Firebase.initializeApp();
    final fcmToken = await FirebaseMessaging.instance.getToken();
    debugPrint(fcmToken);
  }

  Future<void> setup() async {
    isApiLoading = true;
    notifyListeners();

    print("before setup call");
    SetupResponse response = await apiProvider.setup(null);
    print("after setup call");
    print("response :: $response");
    isApiLoading = false;
    notifyListeners();

    if (response.status == true) {
      if (response.update!.type == AppUpdateModel.typeHard) {
        context.go('/appUpdate', extra: AppUpdateType.hard);
        return;
      } else if (response.update!.type == AppUpdateModel.typeSoft) {
        context.go('/appUpdate', extra: AppUpdateType.soft);
        return;
      }

      if (response.user == null) {
        context.go(RoutePath.login);
      } else {
        await response.user!.save();
        context.go(RoutePath.main);
      }
    } else {
      context.go(RoutePath.login);
    }
  }
}
