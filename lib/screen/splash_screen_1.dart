import 'package:flutter/material.dart';
import 'splash_screen_2.dart';

class SplashScreen1 extends StatelessWidget {
  const SplashScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Lingkaran oranye dengan gambar PNG di tengah
            Container(
              width: 250,
              height: 250,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.orange,
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Image.asset('images/bigseblak.png', fit: BoxFit.contain),
              ),
            ),

            const SizedBox(height: 30),

            // Judul
            const Text(
              'Mau makan seblak?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 10),

            // Paragraf
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Nikmati berbagai pilihan seblak lezat kami yang siap memanjakan lidahmu. '
                'Pesan sekarang dan rasakan sensasi pedas gurih khas SeblakSpicy.',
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
                _buildIndicator(true), // aktif
                const SizedBox(width: 8),
                _buildIndicator(false),
                const SizedBox(width: 8),
                _buildIndicator(false),
              ],
            ),

            const SizedBox(height: 40),

            // Tombol Lanjut
            ElevatedButton(
              onPressed: () {
                // Navigasi ke SplashScreen2
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SplashScreen2(),
                  ),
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
                'Lanjut',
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

  // Widget indikator bulat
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
