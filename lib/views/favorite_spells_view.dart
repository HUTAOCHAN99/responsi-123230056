import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorite_spells_controller.dart';
import '../services/notification_service.dart';

class FavoriteSpellsView extends StatelessWidget {
  const FavoriteSpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    final FavoriteSpellsController controller = Get.find<FavoriteSpellsController>();
    final NotificationService _notificationService = NotificationService();

    // Refresh saat view dibuka
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.loadFavorites();
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite Spells'),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              controller.loadFavorites();
              Get.snackbar(
                'Refreshed',
                'Favorite list updated',
                snackPosition: SnackPosition.BOTTOM,
                duration: const Duration(seconds: 1),
              );
            },
            tooltip: 'Refresh favorites',
          ),
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () {
              if (controller.favoriteSpells.isNotEmpty) {
                _showClearAllDialog(context, controller, _notificationService);
              }
            },
            tooltip: 'Clear all favorites',
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.favoriteSpells.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                const SizedBox(height: 20),
                const Text(
                  'No Favorite Spells Yet',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Go to Spells tab and tap the heart icon\nto add spells to your favorites',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    Get.back();
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Go Back'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: controller.favoriteSpells.length,
          itemBuilder: (context, index) {
            final spell = controller.favoriteSpells[index];
            return Dismissible(
              key: Key(spell.key),
              direction: DismissDirection.endToStart,
              onDismissed: (direction) async {
                await controller.removeFavorite(spell.key, spell.value);
                // Kirim notifikasi saat dihapus dari favorite screen
                await _notificationService.showNotification(
                  id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
                  title: '🗑️ Favorite Removed',
                  body: '${spell.value} has been removed from your favorites',
                );
              },
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                color: Colors.red,
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const Icon(Icons.favorite, color: Colors.red),
                  ),
                  title: Text(
                    spell.value,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: const Text(
                    'Favorite Spell',
                    style: TextStyle(fontSize: 12),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      _showDeleteDialog(context, spell.key, spell.value, controller, _notificationService);
                    },
                    tooltip: 'Remove from favorites',
                  ),
                  onTap: () {
                    _showSpellDetailDialog(context, spell.value);
                  },
                ),
              ),
            );
          },
        );
      }),
    );
  }

  void _showDeleteDialog(BuildContext context, String spellId, String spellName, 
      FavoriteSpellsController controller, NotificationService notificationService) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Remove Favorite'),
          content: Text('Are you sure you want to remove "$spellName" from favorites?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                await controller.removeFavorite(spellId, spellName);
                // Kirim notifikasi saat dihapus melalui dialog
                await notificationService.showNotification(
                  id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
                  title: '🗑️ Favorite Removed',
                  body: '$spellName has been removed from your favorites',
                );
                if (context.mounted) Navigator.of(context).pop();
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Remove'),
            ),
          ],
        );
      },
    );
  }

  void _showClearAllDialog(BuildContext context, FavoriteSpellsController controller, 
      NotificationService notificationService) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Clear All Favorites'),
          content: const Text('Are you sure you want to remove all spells from favorites?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                await controller.clearAllFavorites();
                // Kirim notifikasi saat clear all favorites
                await notificationService.showNotification(
                  id: DateTime.now().millisecondsSinceEpoch.remainder(100000),
                  title: '🧹 All Favorites Cleared',
                  body: 'All spells have been removed from your favorites',
                );
                if (context.mounted) Navigator.of(context).pop();
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Clear All'),
            ),
          ],
        );
      },
    );
  }

  void _showSpellDetailDialog(BuildContext context, String spellName) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(spellName),
          content: const Text('This spell has been added to your favorites.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}