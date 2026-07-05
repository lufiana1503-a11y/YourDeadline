import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class PinLockScreen extends StatefulWidget {
  const PinLockScreen({super.key});

  @override
  State<PinLockScreen> createState() => _PinLockScreenState();
}

class _PinLockScreenState extends State<PinLockScreen> {
  String _inputPin = '';
  final int _targetLength = 4;

  void _handleNumberPress(String number) {
    if (_inputPin.length < _targetLength) {
      setState(() {
        _inputPin += number;
      });

      // Jika input PIN selesai sepanjang 4 digit, kita panggil validasi
      if (_inputPin.length == _targetLength) {
        _validateAndNavigate();
      }
    }
  }

  void _handleBackspace() {
    if (_inputPin.isNotEmpty) {
      setState(() {
        _inputPin = _inputPin.substring(0, _inputPin.length - 1);
      });
    }
  }

  void _validateAndNavigate() {
    // Logika verifikasi atau penyimpanan PIN
    Future.delayed(const Duration(milliseconds: 150), () {
      // Sementara langsung berhasil dan kembali atau menuju halaman Dashboard utama
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('PIN Berhasil Dikonfigurasi!'),
          backgroundColor: AppColors.success,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Menggunakan dekorasi gradasi hijau halus sesuai latar "Lock Screen (PIN).jpg"
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFF2F6F3), // Warna gradasi pastel hijau lembut atas
              Color(0xFFFAF9F4), // Warna dasar background broken white bawah
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom Header Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.between,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close_rounded, color: AppColors.textPrimary),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const Text(
                      'YourDeadline',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 48), // Untuk menyeimbangkan posisi teks tengah
                  ],
                ),
              ),
              const Spacer(flex: 1),

              // Bagian Teks Utama
              const Text(
                'Masukkan PIN',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Masukkan PIN untuk membuka\nYourDeadline',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              const Spacer(flex: 1),

              // Indikator Titik PIN (4 Buah Bulatan)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(_targetLength, (index) {
                  bool active = index < _inputPin.length;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: active ? AppColors.primary : Colors.transparent,
                      border: Border.all(
                        color: active ? AppColors.primary : AppColors.border.withOpacity(0.8),
                        width: 1.5,
                      ),
                    ),
                  );
                }),
              ),
              const Spacer(flex: 2),

              // Keyboard Numpad Grid khas desain Figma
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 44.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildKeypadButton('1'),
                        _buildKeypadButton('2'),
                        _buildKeypadButton('3'),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildKeypadButton('4'),
                        _buildKeypadButton('5'),
                        _buildKeypadButton('6'),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildKeypadButton('7'),
                        _buildKeypadButton('8'),
                        _buildKeypadButton('9'),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Kunci Sidik Jari (Biometrik)
                        _buildSpecialButton(
                          icon: Icons.fingerprint_rounded,
                          onPressed: () {
                            // Logika Fingerprint / Face ID (local_auth)
                          },
                        ),
                        _buildKeypadButton('0'),
                        // Backspace Hapus
                        _buildSpecialButton(
                          icon: Icons.backspace_outlined,
                          onPressed: _handleBackspace,
                          isColored: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 2),

              // Link Lupa PIN
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.primary,
                ),
                child: const Text(
                  'Lupa PIN?',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }

  // Builder untuk tombol angka bulat
  Widget _buildKeypadButton(String digit) {
    return InkWell(
      onTap: () => _handleNumberPress(digit),
      borderRadius: BorderRadius.circular(40),
      child: Container(
        width: 76,
        height: 76,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.6), // Tampilan glassmorphic halus
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Center(
          child: Text(
            digit,
            style: const TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 26,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }

  // Builder untuk tombol ikon khusus (Fingerprint, Backspace)
  Widget _buildSpecialButton({
    required IconData icon,
    required VoidCallback onPressed,
    bool isColored = false,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(40),
      child: SizedBox(
        width: 76,
        height: 76,
        child: Center(
          child: Icon(
            icon,
            size: 26,
            color: isColored ? AppColors.primary : AppColors.textSecondary.withOpacity(0.8),
          ),
        ),
      ),
    );
  }
}