import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget boxBesar() {
    return Container(
      width: 120,
      height: 120,
      color: const Color.fromARGB(255, 255, 107, 235),
      child: const Center(
        child: Text(
          "Menu",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget boxKecil() {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          color: const Color.fromARGB(255, 126, 124, 126),
        ),
        const SizedBox(height: 8),
        const Text(
          "Item",
          style: TextStyle(fontSize: 14),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F2F8),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        title: const Text(
          "Daily Success",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Dua kotak besar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                boxBesar(),
                boxBesar(),
              ],
            ),

            const SizedBox(height: 40),

            // Tiga kotak kecil
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                boxKecil(),
                boxKecil(),
                boxKecil(),
              ],
            ),

            const SizedBox(height: 40),

            // Teks panjang
            const Text(
              "Selamat datang di Daily Success, aplikasi yang membantu kamu "
              "mengatur aktivitas harian dengan lebih mudah dan terarah. "
              "Setiap tugas yang kamu selesaikan akan menjadi langkah kecil "
              "menuju tujuan besar. Dengan tampilan sederhana dan nyaman, "
              "aplikasi ini dirancang untuk meningkatkan semangat serta "
              "produktivitas setiap hari.",
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}