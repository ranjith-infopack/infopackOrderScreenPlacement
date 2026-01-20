import '../models/hard_update.dart';
import '../models/auth_user_model.dart';

class SetupResponse {
  bool? status;
  AuthUserModel? user;
  AppUpdateModel? update;
  String? error;

  SetupResponse.fromMap(Map<String, dynamic> data) {
    status = true;
    update = AppUpdateModel(data['version'], data['update']);
    if (data['user'] != null) {
      user = AuthUserModel.fromMap(data['user']);
    }
  }

  SetupResponse.withError(this.status, this.error);
}
