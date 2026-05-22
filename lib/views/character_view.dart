import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/character_controller.dart';
import 'character_detail_view.dart';

class CharacterView extends StatelessWidget {
  const CharacterView({super.key});

  @override
  Widget build(BuildContext context) {
    final CharacterController controller = Get.find<CharacterController>();

    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      if (controller.characters.isEmpty) {
        return const Center(child: Text('No characters found'));
      }
      return ListView.builder(
        itemCount: controller.characters.length,
        itemBuilder: (context, index) {
          final character = controller.characters[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 2,
            child: ListTile(
              leading: character.image != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        character.image!,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 50,
                            height: 50,
                            color: Colors.grey[300],
                            child: const Icon(Icons.person),
                          );
                        },
                      ),
                    )
                  : Container(
                      width: 50,
                      height: 50,
                      color: Colors.grey[300],
                      child: const Icon(Icons.person),
                    ),
              title: Text(
                character.fullName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(character.hogwartsHouse ?? 'Unknown house'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Get.toNamed('/characterDetail', arguments: character),
            ),
          );
        },
      );
    });
  }
}