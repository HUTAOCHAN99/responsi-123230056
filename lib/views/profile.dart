import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';

class profile extends StatelessWidget {
  const profile({super.key});

  static const String userName = AuthController.username;
  static const String password = AuthController.password;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: 16.0),
              child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage(
                  'assets/images/zhofir.jpg',
                ), // Ganti dengan path gambar profil Anda
              ),
            ),
            const Text(
              'Username:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(userName, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            const Text(
              'Password:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(password, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),

      
      
      floatingActionButton: ElevatedButton(onPressed: () {
        Navigator.pushReplacementNamed(context, '/kesanPesan');
      }, child: const Text('Kesan Pesan')),
    );
  }
}
