import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/character.dart';

class CharacterController extends GetxController {
  var characters = <Character>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchCharacters();
    super.onInit();
  }

  void fetchCharacters() async {
    try {
      isLoading(true);
      var result = await ApiService().getCharacters();
      characters.assignAll(result);
      print('Characters loaded: ${characters.length}');
    } catch (e) {
      print('Error fetching characters: $e');
      Get.snackbar('Error', 'Failed to load characters: $e');
    } finally {
      isLoading(false);
    }
  }
}