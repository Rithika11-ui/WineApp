// ignore_for_file: file_names

import 'package:get/get.dart';
import 'package:admin_app/models/Admin_Models.dart';

class AdminAuthController extends GetxController {

  var currentAdmin = UserModel(
    uid: "1",
    name: " Admin",
    email: "admin@wine.com",
    phoneNumber: "+855 000 000",
    location: "Phnom Penh",
    birthdate: "01/01/1990",
    gender: "Other",
    role: UserRole.admin,
    permissions: ["CRUD_PRODUCTS", "MANAGE_COUPONS", "VIEW_USERS"],
  ).obs;

  bool hasPermission(String permission) {
    return currentAdmin.value.permissions.contains(permission);
  }


  bool canManageCoupons() {
    return hasPermission("MANAGE_COUPONS");
  }
}
