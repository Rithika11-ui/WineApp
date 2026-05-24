import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_app/Controller/User/UserAuth.dart';
import 'package:user_app/auth/Login.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final AuthController authController = Get.put(AuthController());

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // Brand Identity Colors
  final Color wineRed = const Color(0xFF640D14);
  final Color charcoal = const Color(0xFF2D2D2D);
  final Color creamBg = const Color(0xFFfffaed);

  InputDecoration _customInput(String label, String hint, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: charcoal.withOpacity(0.6), fontSize: 13),
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.withOpacity(0.5), fontSize: 13),
      prefixIcon: Icon(icon, color: wineRed, size: 20),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: charcoal.withOpacity(0.05)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: wineRed, width: 1.5),
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: wineRed,
              onPrimary: Colors.white,
              onSurface: charcoal,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        authController.date.text =
            "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: creamBg,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                // Logo & Title
                Center(
                  child: Column(
                    children: [
                      Image.asset('assets/images/logo.png', height: 40),
                      const SizedBox(height: 12),
                      Text(
                        "THE CAVAS WINE",
                        style: TextStyle(
                          color: charcoal,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Join our wine legacy",
                        style: TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // OR Divider
                Row(
                  children: [
                    Expanded(child: Divider(color: charcoal.withOpacity(0.2))),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'OR',
                        style: TextStyle(
                          color: charcoal.withOpacity(0.5),
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: charcoal.withOpacity(0.2))),
                  ],
                ),
                const SizedBox(height: 25),

                // Registration Form
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white),
                  ),
                  child: Column(
                    children: [
                      // Full Name
                      TextFormField(
                        controller: authController.name,
                        decoration: _customInput(
                          'Full Name',
                          'John Doe',
                          Icons.person_outline,
                        ),
                      ),
                      const SizedBox(height: 15),

                      // Email
                      TextFormField(
                        controller: authController.email,
                        keyboardType: TextInputType.emailAddress,
                        decoration: _customInput(
                          'Email',
                          'example@wine.com',
                          Icons.email_outlined,
                        ),
                      ),
                      const SizedBox(height: 15),

                      // Date of Birth
                      TextFormField(
                        controller: authController.date,
                        readOnly: true,
                        onTap: () => _selectDate(context),
                        decoration: _customInput(
                          'Date of Birth',
                          'DD/MM/YYYY',
                          Icons.cake_outlined,
                        ),
                      ),
                      const SizedBox(height: 15),

                      // Location
                      TextFormField(
                        controller: authController.location,
                        decoration: _customInput(
                          'Location',
                          'City, Country',
                          Icons.location_on_outlined,
                        ),
                      ),
                      const SizedBox(height: 15),

                      // Phone
                      TextFormField(
                        controller: authController.phone,
                        keyboardType: TextInputType.phone,
                        decoration: _customInput(
                          'Phone Number',
                          '+855...',
                          Icons.phone_outlined,
                        ),
                      ),
                      const SizedBox(height: 15),

                      // Password
                      TextFormField(
                        controller: authController.password,
                        obscureText: _obscurePassword,
                        decoration:
                            _customInput(
                              'Password',
                              '••••••••',
                              Icons.lock_outline,
                            ).copyWith(
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: Colors.grey,
                                  size: 18,
                                ),
                                onPressed: () => setState(
                                  () => _obscurePassword = !_obscurePassword,
                                ),
                              ),
                            ),
                      ),
                      const SizedBox(height: 15),

                      // Confirm Password
                      TextFormField(
                        controller: authController.confirmPassword,
                        obscureText: _obscureConfirmPassword,
                        decoration:
                            _customInput(
                              'Confirm Password',
                              '••••••••',
                              Icons.lock_reset_outlined,
                            ).copyWith(
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscureConfirmPassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: Colors.grey,
                                  size: 18,
                                ),
                                onPressed: () => setState(
                                  () => _obscureConfirmPassword =
                                      !_obscureConfirmPassword,
                                ),
                              ),
                            ),
                      ),
                      const SizedBox(height: 30),

                      // Create Account Button
                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: Obx(
                          () => ElevatedButton(
                            onPressed: authController.isLoading.value
                                ? null
                                : () => authController.register(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: wineRed,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              elevation: 0,
                            ),
                            child: authController.isLoading.value
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text(
                                    'CREATE ACCOUNT',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                _socialButton(
                  icon: 'assets/images/google.png',
                  label: 'Continue with Google',
                  onTap: () {
                    authController.signInWithGoogle();
                    Get.snackbar(
                      'Google Sign In',
                      'Google authentication coming soon!',
                      backgroundColor: Colors.blue,
                      colorText: Colors.white,
                    );
                  },
                ),
                const SizedBox(height: 20),
                _socialButton(
                  icon: 'assets/images/facebook.png',
                  label: 'Continue with Facebook',
                  onTap: () {
                    authController.signInWithFacebook();
                    Get.snackbar(
                      'Facebook Sign In',
                      'Facebook authentication coming soon!',
                      backgroundColor: Colors.blue[800]!,
                      colorText: Colors.white,
                    );
                  },
                ),

                TextButton(
                  onPressed: () => Get.to(() => const Login()),
                  child: RichText(
                    text: TextSpan(
                      text: "Already Have Account? ",
                      style: TextStyle(color: charcoal, fontSize: 14),
                      children: [
                        TextSpan(
                          text: "Login",
                          style: TextStyle(
                            color: wineRed,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialButton({
    required String icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: charcoal.withOpacity(0.1), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: charcoal.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(icon, height: 24),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                color: charcoal,
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
