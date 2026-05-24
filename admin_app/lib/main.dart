import 'package:admin_app/BottomNavbar.dart';
import 'package:admin_app/Controller/CouponController.dart';
import 'package:admin_app/Controller/DashBoadController.dart';
import 'package:admin_app/Controller/ProductController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  try {
    await Firebase.initializeApp();
    // ignore: avoid_print
    print(' Firebase initialized successfully!');
    // ignore: avoid_print
    print('Firebase App Name: ${Firebase.app().name}');
    // ignore: avoid_print
    print('Firebase Options: ${Firebase.app().options}');
  } catch (e) {
    // ignore: avoid_print
    print(' Firebase initialization failed: $e');
  }
  try {
    Get.put(Productcontroller());
    Get.put(Couponcontroller());
    Get.put(DashboardController());
  } catch (err) {
    print("Error : ${err}");
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Bottomnavbar(),
    );
  }
}
