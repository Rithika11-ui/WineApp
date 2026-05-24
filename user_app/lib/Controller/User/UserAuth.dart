// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
// import 'package:get/get.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:user_app/Controller/User/SharePreference.dart';
// import 'package:user_app/widgets/bottomNavbar.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class AuthController extends GetxController {
//   // Text Controllers
//   final name = TextEditingController();
//   final email = TextEditingController();
//   final location = TextEditingController();
//   final password = TextEditingController();
//   final confirmPassword = TextEditingController();
//   final date = TextEditingController();
//   final gender = TextEditingController();
//   final phone = TextEditingController();

//   var isLoading = false.obs;

//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//   final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

//   // ✅ Initialize GoogleSignIn

//   // ========== LOGIN METHOD ==========
//   Future<void> login() async {
//     if (email.text.isEmpty || password.text.isEmpty) {
//       _showError("Please enter email and password");
//       return;
//     }
//     try {
//       isLoading.value = true;
//       UserCredential credential = await _auth.signInWithEmailAndPassword(
//         email: email.text.trim(),
//         password: password.text.trim(),
//       );

//       DocumentSnapshot userDoc = await _firestore
//           .collection('users')
//           .doc(credential.user!.uid)
//           .get();
//       if (userDoc.exists) {
//         await LocalStorage.saveUser(
//           credential.user!.uid,
//           userDoc['name'] ?? "User",
//           userDoc['email'] ?? "",
//         );
//         Get.offAll(() => MainNavigation());
//       }
//     } on FirebaseAuthException catch (e) {
//       _showError(e.message ?? "Login Failed");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // ========== GOOGLE SIGN IN ==========
//   Future<void> signInWithGoogle() async {
//     try {
//       isLoading.value = true;

//       // Force account selection
//       await _googleSignIn.signOut();

//       final GoogleSignInAccount? googleUser = await ;

//       if (googleUser == null) {
//         isLoading.value = false;
//         return;
//       }

//       // ✅ EXTRACTION: googleAuth contains the tokens
//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;

//       final AuthCredential credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.,
//         idToken: googleAuth.idToken,
//       );

//       UserCredential userCredential = await _auth.signInWithCredential(
//         credential,
//       );
//       await _handleSocialUser(userCredential.user!);
//     } catch (e) {
//       log("Google Error: $e");
//       _showError("Google Login Failed. Check SHA-1 in Firebase Console.");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // ========== FACEBOOK SIGN IN ==========
//   Future<void> signInWithFacebook() async {
//     try {
//       isLoading.value = true;
//       final LoginResult result = await FacebookAuth.instance.login(
//         permissions: ['email', 'public_profile'],
//       );

//       if (result.status == LoginStatus.success) {
//         final OAuthCredential credential = FacebookAuthProvider.credential(
//           result.accessToken!.tokenString,
//         );
//         UserCredential userCredential = await _auth.signInWithCredential(
//           credential,
//         );
//         await _handleSocialUser(userCredential.user!);
//       } else {
//         _showError("Facebook Login: ${result.status.name}");
//       }
//     } catch (e) {
//       log("Facebook Error: $e");
//       _showError("Facebook Login Failed. Verify App ID in Android Settings.");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // ========== SOCIAL USER HANDLER ==========
//   Future<void> _handleSocialUser(User user) async {
//     DocumentSnapshot doc = await _firestore
//         .collection('users')
//         .doc(user.uid)
//         .get();

//     if (!doc.exists) {
//       // Creates entry matching your UserModel fields
//       await _firestore.collection('users').doc(user.uid).set({
//         'uid': user.uid,
//         'name': user.displayName ?? "New User",
//         'email': user.email ?? "",
//         'phoneNumber': user.phoneNumber ?? "",
//         'location': "",
//         'birthdate': "",
//         'gender': "",
//         'role': 'user',
//         'createdAt': FieldValue.serverTimestamp(),
//       });
//     }

//     await LocalStorage.saveUser(
//       user.uid,
//       user.displayName ?? "User",
//       user.email ?? "",
//     );
//     Get.offAll(() => MainNavigation());
//   }

//   // ========== REGISTER METHOD ==========
//   Future<void> register() async {
//     if (email.text.isEmpty || password.text.isEmpty) {
//       _showError("Email and Password are required");
//       return;
//     }
//     try {
//       isLoading.value = true;
//       UserCredential credential = await _auth.createUserWithEmailAndPassword(
//         email: email.text.trim(),
//         password: password.text.trim(),
//       );

//       await _firestore.collection('users').doc(credential.user!.uid).set({
//         'uid': credential.user!.uid,
//         'name': name.text.trim(),
//         'email': email.text.trim(),
//         'phoneNumber': phone.text.trim(),
//         'location': location.text.trim(),
//         'birthdate': date.text.trim(),
//         'gender': gender.text.trim(),
//         'role': 'user',
//         'createdAt': FieldValue.serverTimestamp(),
//       });

//       await LocalStorage.saveUser(
//         credential.user!.uid,
//         name.text.trim(),
//         email.text.trim(),
//       );
//       Get.offAll(() => MainNavigation());
//     } on FirebaseAuthException catch (e) {
//       _showError(e.message ?? "Registration failed");
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   void _showError(String message) {
//     Get.snackbar(
//       "Auth Error",
//       message,
//       backgroundColor: Colors.red,
//       colorText: Colors.white,
//       snackPosition: SnackPosition.BOTTOM,
//     );
//   }

//   @override
//   void onClose() {
//     name.dispose();
//     email.dispose();
//     location.dispose();
//     password.dispose();
//     confirmPassword.dispose();
//     date.dispose();
//     gender.dispose();
//     phone.dispose();
//     super.onClose();
//   }
// }

import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

// Ensure these paths match your project structure exactly
import 'package:user_app/Controller/User/SharePreference.dart';
import 'package:user_app/widgets/bottomNavbar.dart';

class AuthController extends GetxController {
  // Text Controllers
  final name = TextEditingController();
  final email = TextEditingController();
  final location = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();
  final date = TextEditingController();
  final gender = TextEditingController();
  final phone = TextEditingController();

  var isLoading = false.obs;

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  // ========== LOGIN METHOD ==========
  Future<void> login() async {
    if (email.text.isEmpty || password.text.isEmpty) {
      _showError("Please enter email and password");
      return;
    }
    try {
      isLoading.value = true;
      UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(credential.user!.uid)
          .get();

      if (userDoc.exists) {
        await LocalStorage.saveUser(
          credential.user!.uid,
          userDoc['name'] ?? "User",
          userDoc['email'] ?? "",
        );
        Get.offAll(() => MainNavigation());
      }
    } on FirebaseAuthException catch (e) {
      _showError(e.message ?? "Login Failed");
    } finally {
      isLoading.value = false;
    }
  }

  // ========== GOOGLE SIGN IN ==========
  Future<void> signInWithGoogle() async {
    try {
      isLoading.value = true;

      // 1. Trigger the Google Authentication flow
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();

      // 2. Obtain auth details (tokens) from the request
      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      // 3. Create a new credential for Firebase
      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.idToken,
        idToken: googleAuth.idToken,
      );

      // 4. Sign in to Firebase with the credential
      UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      // 5. Save to Firestore and Local Storage
      await _handleSocialUser(userCredential.user!);
    } catch (e) {
      print("Google Error: $e");
      _showError("Google Login Failed. Check SHA-1 and google-services.json");
    } finally {
      isLoading.value = false;
    }
  }

  // ========== FACEBOOK SIGN IN ==========
  Future<void> signInWithFacebook() async {
    try {
      isLoading.value = true;
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      if (result.status == LoginStatus.success) {
        final OAuthCredential credential = FacebookAuthProvider.credential(
          result.accessToken!.tokenString,
        );
        UserCredential userCredential = await _auth.signInWithCredential(
          credential,
        );
        await _handleSocialUser(userCredential.user!);
      } else {
        _showError("Facebook Login: ${result.status.name}");
      }
    } catch (e) {
      log("Facebook Error: $e");
      _showError("Facebook Login Failed. Verify App ID in Android Settings.");
    } finally {
      isLoading.value = false;
    }
  }

  // ========== SOCIAL USER HANDLER ==========
  Future<void> _handleSocialUser(User user) async {
    DocumentSnapshot doc = await _firestore
        .collection('users')
        .doc(user.uid)
        .get();

    if (!doc.exists) {
      // Creates entry matching your UserModel fields for first-time social login
      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'name': user.displayName ?? "New User",
        'email': user.email ?? "",
        'phoneNumber': user.phoneNumber ?? "",
        'location': "",
        'birthdate': "",
        'gender': "",
        'role': 'user',
        'createdAt': FieldValue.serverTimestamp(),
      });
    }

    await LocalStorage.saveUser(
      user.uid,
      user.displayName ?? "User",
      user.email ?? "",
    );
    Get.offAll(() => MainNavigation());
  }

  // ========== REGISTER METHOD ==========
  Future<void> register() async {
    if (email.text.isEmpty || password.text.isEmpty) {
      _showError("Email and Password are required");
      return;
    }
    try {
      isLoading.value = true;
      UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );

      await _firestore.collection('users').doc(credential.user!.uid).set({
        'uid': credential.user!.uid,
        'name': name.text.trim(),
        'email': email.text.trim(),
        'phoneNumber': phone.text.trim(),
        'location': location.text.trim(),
        'birthdate': date.text.trim(),
        'gender': gender.text.trim(),
        'role': 'user',
        'createdAt': FieldValue.serverTimestamp(),
      });

      await LocalStorage.saveUser(
        credential.user!.uid,
        name.text.trim(),
        email.text.trim(),
      );
      Get.offAll(() => MainNavigation());
    } on FirebaseAuthException catch (e) {
      print("Error to auth : ${e}");
      _showError(e.message ?? "Registration failed");
    } finally {
      isLoading.value = false;
    }
  }

  void _showError(String message) {
    Get.snackbar(
      "Auth Error",
      message,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(15),
    );
  }

  @override
  void onClose() {
    name.dispose();
    email.dispose();
    location.dispose();
    password.dispose();
    confirmPassword.dispose();
    date.dispose();
    gender.dispose();
    phone.dispose();
    super.onClose();
  }
}
