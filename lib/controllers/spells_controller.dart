import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harry_potter/controllers/favorite_spells_controller.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../services/api_service.dart';
import '../services/notification_service.dart';
import '../models/spell.dart';

class SpellsController extends GetxController {
  var spells = <Spell>[].obs;
  var isLoading = true.obs;
  late Box favoriteBox;
  final NotificationService _notificationService = NotificationService();
  
  // Counter untuk memberikan ID unik pada notifikasi
  int _notificationId = 0;

  @override
  void onInit() {
    super.onInit();
    initResources();
  }

  Future<void> initResources() async {
    await initHive();
    await initNotifications();
    await fetchSpells();
  }

  Future<void> initNotifications() async {
    try {
      await _notificationService.init();
      debugPrint('Notification service initialized');
    } catch (e) {
      debugPrint('Error initializing notifications: $e');
    }
  }

  Future<void> initHive() async {
    try {
      favoriteBox = await Hive.openBox('favoriteSpells');
      debugPrint('Hive box opened, favorite count: ${favoriteBox.length}');
    } catch (e) {
      debugPrint('Error opening Hive box: $e');
    }
  }

  Future<void> fetchSpells() async {
    try {
      isLoading(true);
      debugPrint('Fetching spells from API...');
      var result = await ApiService().getSpells();
      spells.assignAll(result);
      debugPrint('Spells loaded successfully: ${spells.length} spells');
    } catch (e) {
      debugPrint('Error fetching spells: $e');
      Get.snackbar(
        'Error', 
        'Failed to load spells: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading(false);
    }
  }

  bool isFavorite(Spell spell) {
    return favoriteBox.containsKey(spell.id);
  }

  Future<void> toggleFavorite(Spell spell) async {
    try {
      if (isFavorite(spell)) {
        // Hapus dari favorit
        await favoriteBox.delete(spell.id);
        
        // Tampilkan snackbar
        Get.snackbar(
          'Removed from Favorites', 
          '${spell.name} has been removed',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
          icon: const Icon(Icons.favorite_border, color: Colors.white),
        );
        
        debugPrint('Removed from favorites: ${spell.name}');
        
        // Kirim notifikasi saat dihapus dari favorit
        await _notificationService.showNotification(
          id: _getNextNotificationId(),
          title: '🗑️ Favorite Removed',
          body: '${spell.name} has been removed from your favorites',
        );
      } else {
        // Tambah ke favorit
        await favoriteBox.put(spell.id, spell.name);
        
        // Tampilkan snackbar
        Get.snackbar(
          'Added to Favorites!', 
          '${spell.name} has been added',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
          icon: const Icon(Icons.favorite, color: Colors.white),
        );
        
        debugPrint('Added to favorites: ${spell.name}');
        
        // Kirim notifikasi lokal
        await _notificationService.showNotification(
          id: _getNextNotificationId(),
          title: '✨ Favorite Spell Added!',
          body: '${spell.name} has been added to your favorites',
        );
      }
      
      // Update UI di spells view (otomatis karena reactive)
      update();
      
      // Sinkronkan dengan FavoriteSpellsController jika ada
      await syncFavoriteController();
      
      // Refresh tampilan spells
      refresh();
      
    } catch (e) {
      debugPrint('Error toggling favorite: $e');
      Get.snackbar(
        'Error',
        'Failed to update favorites: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Method untuk mendapatkan ID notifikasi yang unik
  int _getNextNotificationId() {
    _notificationId++;
    return _notificationId;
  }

  // Method untuk sinkronisasi dengan FavoriteSpellsController
  Future<void> syncFavoriteController() async {
    if (Get.isRegistered<FavoriteSpellsController>()) {
      try {
        final favoriteController = Get.find<FavoriteSpellsController>();
        favoriteController.loadFavorites();
        debugPrint('Synced with FavoriteSpellsController');
      } catch (e) {
        debugPrint('Error syncing with FavoriteSpellsController: $e');
      }
    }
  }

  // Method untuk mendapatkan jumlah favorit
  int getFavoriteCount() {
    return favoriteBox.length;
  }

  // Method untuk mendapatkan semua favorit
  List<MapEntry<String, String>> getAllFavorites() {
    final List<MapEntry<String, String>> favorites = [];
    for (var key in favoriteBox.keys) {
      favorites.add(MapEntry(key.toString(), favoriteBox.get(key).toString()));
    }
    return favorites;
  }

  // Method untuk clear semua favorit
  Future<void> clearAllFavorites() async {
    try {
      await favoriteBox.clear();
      
      Get.snackbar(
        'Favorites Cleared',
        'All spells have been removed from favorites',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      
      // Kirim notifikasi untuk clear all favorites
      await _notificationService.showNotification(
        id: _getNextNotificationId(),
        title: '🧹 Favorites Cleared',
        body: 'All spells have been removed from your favorites',
      );
      
      // Update UI
      update();
      
      // Sinkronkan dengan controller lain
      await syncFavoriteController();
      
    } catch (e) {
      debugPrint('Error clearing favorites: $e');
      Get.snackbar(
        'Error',
        'Failed to clear favorites: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Method untuk refresh data spells
  Future<void> refreshSpells() async {
    await fetchSpells();
  }

  @override
  void onClose() {
    // Clean up jika diperlukan
    super.onClose();
  }
}