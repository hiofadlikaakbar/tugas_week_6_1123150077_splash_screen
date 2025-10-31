import 'package:flutter/material.dart';
import 'package:splash_screen/login/login.dart';
import 'splash_screen_2.dart';

class SplashScreen3 extends StatelessWidget {
  const SplashScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // 🔹 Tombol back manual di pojok kiri atas
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Baris atas untuk tombol kembali
            Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(
                  Icons.chevron_left,
                  size: 32,
                  color: Colors.orange,
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SplashScreen2(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Gambar dalam lingkaran oranye
            Container(
              width: 250,
              height: 250,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orange,
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Image.asset(
                  'images/seblakceker.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Judul
            const Text(
              'Siap menjadi pejuang pedas pertama SeblakSpicy?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 10),

            // Deskripsi
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Dari seblak kering hingga seblak kuah pedas, semua siap disajikan '
                'Rasakan kegilaan yang tak terduga dari SeblakSpicy',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.orange,
                  height: 1.5,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Indikator posisi splash
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildIndicator(false),
                const SizedBox(width: 8),
                _buildIndicator(false),
                const SizedBox(width: 8),
                _buildIndicator(true),
              ],
            ),

            const SizedBox(height: 40),

            // Tombol ke halaman login
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Mulai',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // indikator kecil di bawah
  Widget _buildIndicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: isActive ? 14 : 10,
      height: isActive ? 14 : 10,
      decoration: BoxDecoration(
        color: isActive ? Colors.orange : Colors.orange.shade200,
        shape: BoxShape.circle,
      ),
    );
  }
}
