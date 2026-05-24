import 'dart:developer';

import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:user_app/auth/Login.dart';
import 'package:user_app/screens/homepage.dart';

class LocalStorage {
  static Future<void> saveUser(String uid, String name, String email) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('uid', uid);
    await pref.setString('name', name);
    await pref.setString('email', email);
    await pref.setBool('isLogin', true);

    log("User Session Saved Locally");
  }

  Future<bool> checkLogin() async {
    final pref = await SharedPreferences.getInstance();
    bool login = pref.getBool('isLogin') ?? false;

    if (login) {
      Get.offAll(() => Homepage());
      return true;
    } else {
      Get.offAll(() => Login());
      return false;
    }
  }

  Future<void> logout() async {
    final pref = await SharedPreferences.getInstance();
    await pref.clear();
  }
}
