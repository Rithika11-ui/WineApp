import 'package:get/get.dart';

class EditProfileController extends GetxController {
  // 1. Use .obs to make variables reactive
  var name = "Bagja Alfatih".obs;
  var email = "bagjiaalfatih17@gmail.com".obs;
  var phoneNumber = "+62 821 1234 1234".obs;
  var weight = "64".obs;
  var height = "175.5".obs;
  var gender =
      "Male".obs; // Changed to String to match your 'Male'/'Female' buttons
  var date = "7 July 2002".obs;

  // 2. Fixed update function
  void updateProfile({
    required String newName,
    required String newEmail,
    required String newPhone,
    required String newWeight,
    required String newHeight,
    required String newGender,
  }) {
    // Assign new values to the observable variables
    name.value = newName;
    email.value = newEmail;
    phoneNumber.value = newPhone;
    weight.value = newWeight;
    height.value = newHeight;
    gender.value = newGender;

    print("Profile Updated: ${name.value}");
  }
}
