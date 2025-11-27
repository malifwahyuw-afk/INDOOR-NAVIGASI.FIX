import 'dart:ui';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller untuk mengambil input user
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Fungsi Logika Login
  void _handleLogin() {
    print("Email:alifwahyu112@gnmail.com ${_emailController.text}");
    print("Password:alifwahyu112 ${_passwordController.text}");
    // Tambahkan logika autentikasi di sini
  }

  // Fungsi Logika Sign Up
  void _handleSignUp() {
    print("Navigasi ke halaman Sign Up");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. BACKGROUND GRADIENT & PATTERN
          // Kita buat container gradient full screen
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF00F5A0), // Hijau Neon (Kiri Atas)
                  Color(0xFF00D2FF), // Biru Langit
                  Color(0xFF6A82FB), // Ungu Kebiruan (Kanan Bawah)
                ],
              ),
            ),
          ),

          // Dekorasi Lingkaran/Garis Abstrak Background (Opsional untuk detail)
          Positioned(
            top: -50,
            left: -50,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),

          // 2. GLASS CARD (KONTEN UTAMA)
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(40), // Sudut membulat besar
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // Efek Blur
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 50),
                    decoration: BoxDecoration(
                      color:
                          Colors.white.withOpacity(0.15), // Transparansi putih
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3), // Border tipis
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          spreadRadius: 5,
                        )
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // --- LOGO ---
                        // Idealnya gunakan Image.asset('assets/logo.png')
                        // Di sini saya buat replika ikon menggunakan Icon & Container
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Colors.blueAccent, Colors.blue],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.4),
                                blurRadius: 15,
                                offset: const Offset(0, 10),
                              )
                            ],
                          ),
                          child: const Icon(
                            Icons.location_on_rounded,
                            size: 60,
                            color: Colors.white,
                          ),
                        ),
                        // Simbol Wifi di atas (sedikit manual positioning)
                        Transform.translate(
                          offset: const Offset(0, -10),
                          child: const Icon(Icons.wifi,
                              color: Colors.blue, size: 30),
                        ),

                        const SizedBox(height: 20),

                        // --- TITLE ---
                        const Text(
                          "INDOOR NAVIGATION",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.2,
                          ),
                        ),

                        const SizedBox(height: 40),

                        // --- INPUT: EMAIL ---
                        _buildGlassTextField(
                          controller: _emailController,
                          hintText: "Email",
                          icon: Icons.email_outlined,
                        ),

                        const SizedBox(height: 20),

                        // --- INPUT: PASSWORD ---
                        _buildGlassTextField(
                          controller: _passwordController,
                          hintText: "Password",
                          icon: Icons.lock_outline,
                          isPassword: true,
                        ),

                        const SizedBox(height: 30),

                        // --- BUTTON: LOGIN ---
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: _handleLogin,
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  const Color(0xFF0099FF), // Biru solid terang
                              foregroundColor: Colors.white,
                              elevation: 5,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        // --- BUTTON: SIGN UP ---
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: _handleSignUp,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white
                                  .withOpacity(0.3), // Semi transparan putih
                              foregroundColor:
                                  Colors.white, // Warna teks (splash)
                              elevation: 0,
                              side: BorderSide(
                                color: Colors.white.withOpacity(0.5),
                                width: 1,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              "Sign Up",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors
                                    .white, // Teks biru gelap agar kontras
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        // --- FOOTER: FORGOT PASSWORD ---
                        TextButton(
                          onPressed: () {
                            print("Forgot Password clicked");
                          },
                          child: const Text(
                            "Forgot Password?",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Widget untuk Text Field agar kodenya rapi
  Widget _buildGlassTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15), // Background kolom input
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.3)),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        style: const TextStyle(color: Colors.white), // Teks input user putih
        cursorColor: Colors.white,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
          prefixIcon: Icon(icon, color: Colors.white70),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    );
  }
}
