import 'package:get/get.dart';
import 'package:harry_potter/models/house.dart';
import '../services/api_service.dart';

class HouseController extends GetxController {
  var Houses = <House>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    fetchHouses();
    super.onInit();
  }

  void fetchHouses() async {
    try {
      isLoading(true);
      var result = await ApiService().getHouses();
      Houses.assignAll(result);
      print('Houses loaded: ${Houses.length}');
    } catch (e) {
      print('Error fetching Houses: $e');
      Get.snackbar('Error', 'Failed to load Houses: $e');
    } finally {
      isLoading(false);
    }
  }

  void toggleChecked(int index) {
    Houses[index].checked = !Houses[index].checked;
    Houses.refresh();
  }
}

