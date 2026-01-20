import 'dart:convert';
import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

import '../values/constant.dart';

class AuthUserModel {
  String? token;
  String? id;
  String? name;
  String? mobile;
  String? email;
  String? companyId;
  String? companyName;

  AuthUserModel({
    this.token,
    this.id,
    this.name,
    this.mobile,
    this.email,
    this.companyId,
    this.companyName,
  });

  AuthUserModel.fromMap(Map<String, dynamic> data) {
    token = data['token'];
    id = data['id'];
    name = data['name'];
    mobile = data['mobile'];
    email = data['email'];
    companyId = data['company_id'];
    companyName = data['company_name'];
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'id': id,
        'name': name,
        'mobile': mobile,
        'email': email,
        'company_id': companyId,
        'company_name': companyName,
      };

  Future<bool> save() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    try {
      return await prefs.setString(constant.prefsUser, json.encode(this));
    } catch (e) {
      log(e.toString(), name: 'Error saving user to shared preferences');
    }

    return false;
  }

  static Future<AuthUserModel?> get() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString(constant.prefsUser);

    if (userJson != null) {
      try {
        AuthUserModel user = AuthUserModel.fromMap(json.decode(userJson));
        return user;
      } catch (e) {
        log(e.toString(), name: 'Error getting user from shared preferences');
      }
    }

    return null;
  }

  Future<bool> delete() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return await preferences.clear();
  }
}
