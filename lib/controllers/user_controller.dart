import '../controllers/connectivity_controller.dart';
import '../core/router.dart';
import '../models/auth_user_model.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/widgets.dart';

import '../response_handlers/setup_response.dart';

class UserController extends ConnectivityController {
  AuthUserModel? user;
  // List<CourseBookingMedium> bookingMediums = [];
  // List<CourseFundAccount> bookingAccounts = [];

  UserController() {
    setUser();
    loadConstantFromSetup();
  }

  Future loadConstantFromSetup() async {
    SetupResponse response = await apiProvider.setup(null);
    if (response.status == true) {
      notifyListeners();
    }
  }

  AuthUserModel? getUser() => user;

  Future setUser({AuthUserModel? user_}) async {
    user = user_ ?? await AuthUserModel.get();
    notifyListeners();
  }

  bool get isGuest =>
      (user == null || user!.token == null || user!.token!.isEmpty);

  void logout(BuildContext context) async {
    // set user as null to pass isGuest validations
    context.go('/login');
    user?.delete();
    user = null;
  }
}
