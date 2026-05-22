import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harry_potter/views/house_view.dart';
import 'character_view.dart';
import 'spells_view.dart';
import '../controllers/auth_controller.dart';

class MainView extends StatelessWidget {
  const MainView({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();
    final RxInt selectedIndex = 0.obs;

    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(selectedIndex.value == 0 ? 'Harry Potter Characters' : 'Spells')),
        backgroundColor: Colors.deepPurple,
        actions: [
            IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Get.toNamed('/profile'),
            tooltip: 'profile',
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Get.toNamed('/favorites'),
            tooltip: 'Favorite Spells',
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authController.logout();
              Get.snackbar('Logout', 'You have been logged out');
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Obx(() {
        switch (selectedIndex.value) {
          case 0:
            return const CharacterView();
          case 1:
            return const SpellsView();
          case 2:
            return const HouseView();
          default:
            return const Center(child: Text('Page not found'));
        }

      }),
      bottomNavigationBar: Obx(() => BottomNavigationBar(
        currentIndex: selectedIndex.value,
        onTap: (index) => selectedIndex.value = index,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Characters',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome), // Ganti Icons.magic dengan Icons.auto_awesome
            label: 'Spells',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home), // Ganti Icons.house dengan Icons.home
            label: 'Houses',
          ),
        ],
      )),
    );
  }
}