import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:harry_potter/views/kesan_pesan.dart';
import 'package:harry_potter/views/profile.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'bindings/app_bindings.dart';
import 'views/login_view.dart';
import 'views/main_view.dart';
import 'views/character_detail_view.dart';
import 'views/favorite_spells_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('favoriteSpells');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Harry Potter App',
      initialRoute: '/login',
      initialBinding: AppBindings(),
      getPages: [
        GetPage(name: '/login', page: () => const LoginView()),
        GetPage(name: '/main', page: () => const MainView()),
        GetPage(name: '/characterDetail', page: () => CharacterDetailView(character: Get.arguments)),
        GetPage(name: '/favorites', page: () => const FavoriteSpellsView()),
        GetPage(name: '/profile', page: () => const profile()),
        GetPage(name: '/kesanPesan', page: () => const KesanPesan()),
      ],
      debugShowCheckedModeBanner: false,
    );
  }
}