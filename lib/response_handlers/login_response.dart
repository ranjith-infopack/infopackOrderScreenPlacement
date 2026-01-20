import '../models/auth_user_model.dart';

enum LoginResponseAction { sendOtp, verifyOtp, login, reLogin }

class LoginResponse {
  bool? status;
  AuthUserModel? user;
  String? error;
  String? message;
  LoginResponseAction action = LoginResponseAction.sendOtp;

  LoginResponse.fromMap(Map<String, dynamic> responseData) {
    status = true;
    if (responseData['status'] == -1) {
      // Error message in responseData['error']
      status = false;
      message = responseData['error'];
    } else if (responseData['status'] == 2) {
      // OTP sent to mobile
      message = responseData['data'];
      action = LoginResponseAction.verifyOtp;
    } else if (responseData['status'] == 3) {
      user = AuthUserModel.fromMap(responseData['data']['user']);
      action = LoginResponseAction.login;
    } else if (responseData['status'] == 4) {
      action = LoginResponseAction.reLogin;
    }else {
      // This should not occur
      status = false;
      message = 'Something went wrong. Please try again.';
    }
  }

  LoginResponse.withError(this.status, this.error);
}
