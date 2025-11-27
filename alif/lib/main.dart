import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:alif/login_screen.dart';

void main() {
  runApp(const InnavApp());
}

class InnavApp extends StatelessWidget {
  const InnavApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'INNAV RSI Ahmad Yani',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Menggunakan font Poppins.
        // Jika masih merah, pastikan jalankan 'flutter pub get' di terminal
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
      ),
      home: const LoginScreen(),
    );
  }
}

// --- CLASS MAPSCREEN ---
class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Peta Rumah Sakit"),
        backgroundColor: const Color(0xFF2979FF),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.map_outlined, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              "Selamat Datang di INNAV",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
              child: const Text("Logout"),
            ),
          ],
        ),
      ),
    );
  }
}
