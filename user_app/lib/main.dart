import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:user_app/Controller/Cart_Controller.dart';
import 'package:user_app/Controller/Favorite_Controller.dart';
import 'package:user_app/Controller/User/SharePreference.dart';
import 'package:user_app/auth/Login.dart';
import 'package:user_app/screens/profile.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // await Firebase.initializeApp();
  try {
    await Firebase.initializeApp();
    print(' Firebase initialized successfully!');
    print('Firebase App Name: ${Firebase.app().name}');
    print('Firebase Options: ${Firebase.app().options}');
  } catch (e) {
    print(' Firebase initialization failed: $e');
  }

  Get.put(LocalStorage());
  Get.put(CartController());
  Get.put(FavoriteController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(debugShowCheckedModeBanner: false, home: Login());
  }
}
