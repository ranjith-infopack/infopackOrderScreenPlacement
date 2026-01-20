// ignore_for_file: use_build_context_synchronously

import 'package:flutter/cupertino.dart';
import 'package:workdone/controllers/connectivity_controller.dart';
import 'package:workdone/response_handlers/login_response.dart';
import 'package:workdone/core/router.dart';
import 'package:go_router/go_router.dart';

class SignupController extends ConnectivityController {
  String? mobile;
  String? otp;
  BuildContext buildContext;

  String? message;
  bool showError = false;
  bool isLoading = false;
  bool isOtpSent = false;

  int resendCountDown = 30;

  final fullNameController = TextEditingController();
  final mobileNumberController = TextEditingController();
  final contactPersonController = TextEditingController();
  final emailController = TextEditingController();
  final otpTxtEdtCtrl = TextEditingController();

  SignupController(this.buildContext) {
    // mobileTxtEdtCtrl.text = '7276894525';
  }

  Future register() async {
    mobile = mobileNumberController.text.trim();
    otp = otpTxtEdtCtrl.text.trim();
    Map<String, dynamic> request = {};
    request["dedupe"] = true;

    if (fullNameController.text.isEmpty) {
      return 'Please enter the company name';
    } else {
      request["name"] = fullNameController.text.trim();
    }

    if (contactPersonController.text.isEmpty) {
      return 'Please enter the contact name';
    } else {
      request["contact_person"] = contactPersonController.text.trim();
    }

    if (mobile != null && mobile!.length != 10) {
      return 'Please enter the valid mobile number';
    } else {
      request["mobile"] = mobile;
    }

    if (emailController.text.isEmpty) {
      return "Please enter email id";
    } else {
      request["email"] = emailController.text.trim();
    }

    if (isOtpSent && otp!.isEmpty) {
      return 'Please enter the OTP';
    }

    if (otp!.isNotEmpty) {
      request['otp'] = otp;
    } else {
      startResendOtpCountDown();
    }

    isLoading = true;
    notifyListeners();

    LoginResponse response = await apiProvider.register(request);
    if (response.action == LoginResponseAction.reLogin) {
      buildContext.go(RoutePath.login);
    } else if (response.action == LoginResponseAction.verifyOtp) {
      isOtpSent = true;
      isLoading = false;
      notifyListeners();
      return 'OTP sent to $mobile';
    }
    isLoading = false;
    notifyListeners();
    if (response.status == false) {
      return response.error;
    }
    return "Registered successfully";
  }

  void startResendOtpCountDown() {
    resendCountDown--;
  }
}
