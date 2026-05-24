// ignore_for_file: file_names

import 'package:admin_app/ProductPage.dart';
import 'package:admin_app/Profile.dart';
import 'package:admin_app/UserPage.dart';
import 'package:admin_app/homepage.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class MainNavigationController extends GetxController {
  var selectedIndex = 0.obs;
}

class Bottomnavbar extends StatefulWidget {
  const Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

class _BottomnavbarState extends State<Bottomnavbar> {
  final Color wineRed = const Color(0xFF640D14);

  final MainNavigationController navCtrl = Get.put(MainNavigationController());

  final List<Widget> _pages = [
    AdminHomepage(),
    ProductPage(),
    CustomerPage(),
    ProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, 
      body: Obx(
        () => AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _pages[navCtrl.selectedIndex.value],
        ),
      ),
      bottomNavigationBar: Container(
        // Margin: 25 horizontal for floating effect, 15 bottom to move it down
        margin: const EdgeInsets.fromLTRB(25, 0, 25, 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Obx(
            () => BottomNavigationBar(
              currentIndex: navCtrl.selectedIndex.value,
              onTap: (index) {
                navCtrl.selectedIndex.value = index;
                if (index == 2) {
                  // favController.clearBadge();
                }
              },
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: wineRed,
              unselectedItemColor: Colors.grey.shade400,

            
              showSelectedLabels: true,
              showUnselectedLabels: true, 
              selectedFontSize: 12,
              unselectedFontSize: 12, 
              elevation: 0,

              items: [
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.only(top: 10), 
                    child: const Icon(Icons.home_filled),
                  ),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.shop),
                  label: 'Product',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: 'Settings',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.settings),
                  label: 'Settings',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
