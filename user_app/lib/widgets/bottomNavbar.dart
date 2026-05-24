import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:user_app/Controller/Favorite_Controller.dart';
import 'package:user_app/Controller/User/UserEdit.dart';
import 'package:user_app/screens/Cart.dart';
import 'package:user_app/screens/Favorite.dart';
import 'package:user_app/screens/ShopPage.dart';
import 'package:user_app/screens/homepage.dart';
import 'package:user_app/screens/profile.dart';

class MainNavigationController extends GetxController {
  var selectedIndex = 0.obs;
}

class MainNavigation extends StatelessWidget {
  MainNavigation({super.key});

  final MainNavigationController navCtrl = Get.put(MainNavigationController());
  final FavoriteController favController = Get.find<FavoriteController>();
  final EditProfileController editController = Get.put(EditProfileController());

  final Color wineRed = const Color(0xFF640D14);

  final List<Widget> _pages = [
    Homepage(),
    ShopPage(),
    FavoritesPage(),
    CartPage(),
    ProfileScreen(),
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
                  favController.clearBadge();
                }
              },
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.white,
              selectedItemColor: wineRed,
              unselectedItemColor: Colors.grey.shade400,

              // --- CENTERING LOGIC ---
              showSelectedLabels: true,
              showUnselectedLabels: true, // Keeps icons from jumping
              selectedFontSize: 12,
              unselectedFontSize: 12, // Identical size keeps icons centered
              elevation: 0,

              items: [
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.only(top: 10), // Moves item down
                    child: const Icon(Icons.home_filled),
                  ),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: const Icon(Icons.storefront_outlined),
                  ),
                  label: "Shop",
                ),
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Badge(
                      isLabelVisible: favController.badgeCount.value > 0,
                      label: Text(
                        "${favController.badgeCount.value}",
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.white,
                        ),
                      ),
                      backgroundColor: wineRed,
                      child: const Icon(Icons.favorite_border),
                    ),
                  ),
                  label: "Favorite",
                ),
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: const Icon(Icons.shopping_bag_outlined),
                  ),
                  label: "Cart",
                ),
                BottomNavigationBarItem(
                  icon: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: const Icon(Icons.person_outline),
                  ),
                  label: "Profile",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
