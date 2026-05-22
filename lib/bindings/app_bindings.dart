import 'package:get/get.dart';
import 'package:harry_potter/controllers/house_contoller.dart';
import '../controllers/auth_controller.dart';
import '../controllers/character_controller.dart';
import '../controllers/spells_controller.dart';
import '../controllers/favorite_spells_controller.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // Gunakan Get.put agar langsung tersedia
    Get.put<AuthController>(AuthController(), permanent: true);
    Get.put<CharacterController>(CharacterController(), permanent: true);
    Get.put<SpellsController>(SpellsController(), permanent: true);
    Get.put<FavoriteSpellsController>(FavoriteSpellsController(), permanent: true);
    Get.put<HouseController>(HouseController(), permanent: true);
  }
}