import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harry_potter/controllers/house_contoller.dart';


class HouseView extends StatelessWidget {
  const HouseView({super.key});

  @override
  Widget build(BuildContext context) {
    final HouseController houseController = Get.find<HouseController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Houses'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Obx(() {
        if (houseController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        } else if (houseController.Houses.isEmpty) {
          return const Center(child: Text('No houses found'));
        } else {
          return ListView.builder(
            itemCount: houseController.Houses.length,
            itemBuilder: (context, index) {
              final house = houseController.Houses[index];
              return ListTile(
                title: Text(house.house),
                subtitle: Text('Founder: ${house.founder} | Ghost: ${house.ghost}'),
                leading: Text(house.emoji, style: const TextStyle(fontSize: 30)),
                trailing: Checkbox(
                  value: house.checked,
                  onChanged: (value) {
                    houseController.toggleChecked(index);
                  },
                ),
              );
            },
          );
        }
      }),
    );
  }
}