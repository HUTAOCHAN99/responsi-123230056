import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/spells_controller.dart';

class SpellsView extends StatelessWidget {
  const SpellsView({super.key});

  @override
  Widget build(BuildContext context) {
    final SpellsController controller = Get.find<SpellsController>();

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text('Loading spells...'),
            ],
          ),
        );
      }
      
      if (controller.spells.isEmpty) {
        return const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.science, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text('No spells found'),
            ],
          ),
        );
      }
      
      return ListView.builder(
        itemCount: controller.spells.length,
        itemBuilder: (context, index) {
          final spell = controller.spells[index];
          final isFav = controller.isFavorite(spell);
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Icon(Icons.science, color: Colors.deepPurple),
              ),
              title: Text(
                spell.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                spell.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12),
              ),
              trailing: IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : Colors.grey,
                  size: 28,
                ),
                onPressed: () => controller.toggleFavorite(spell),
                tooltip: isFav ? 'Remove from favorites' : 'Add to favorites',
              ),
            ),
          );
        },
      );
    });
  }
}