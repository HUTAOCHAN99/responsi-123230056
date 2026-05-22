import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class FavoriteSpellsController extends GetxController {
  var favoriteSpells = <MapEntry<String, String>>[].obs;
  var isLoading = false.obs;
  late Box favoriteBox;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    isLoading(true);
    favoriteBox = Hive.box('favoriteSpells');
    final List<MapEntry<String, String>> favorites = [];
    for (var key in favoriteBox.keys) {
      favorites.add(MapEntry(key.toString(), favoriteBox.get(key).toString()));
    }
    favoriteSpells.assignAll(favorites);
    isLoading(false);
  }

  Future<void> removeFavorite(String spellId, String spellName) async {
    await favoriteBox.delete(spellId);
    loadFavorites(); // Reload setelah dihapus
    
    Get.snackbar(
      'Removed',
      '$spellName removed from favorites',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  Future<void> clearAllFavorites() async {
    await favoriteBox.clear();
    loadFavorites(); // Reload setelah clear
    
    Get.snackbar(
      'Cleared',
      'All favorites have been cleared',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: const Duration(seconds: 2),
    );
  }

  bool isFavorite(String spellId) {
    if (favoriteBox == null) return false;
    return favoriteBox.containsKey(spellId);
  }
}