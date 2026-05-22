import 'package:flutter/material.dart';

class KesanPesan extends StatelessWidget {
  const KesanPesan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kesan Pesan'),
        backgroundColor: Colors.deepPurple,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Text(
          'alhamdulillah saya sangat senang bisa mengikuti praktikum ini, karena saya bisa belajar banyak hal baru tentang flutter dan juga bisa membuat aplikasi yang menarik. saya juga sangat berterima kasih kepada kakak pengajar yang sudah memberikan materi yang sangat bermanfaat dan juga memberikan tugas yang menantang. saya berharap bisa terus belajar dan berkembang di bidang flutter ini.',
        ),
      ),
    );
  }
}
