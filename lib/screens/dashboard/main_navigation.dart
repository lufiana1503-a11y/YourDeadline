import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart'; // Sesuaikan path ini dengan project-mu
import '../beranda/beranda_screen.dart';       // IMPORT halaman beranda yang baru kita buat

// Placeholder sementara hanya untuk halaman yang BELUM kita buat kodenya
class KalenderScreen extends StatelessWidget { const KalenderScreen({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Kalender'))); }
class StatistikScreen extends StatelessWidget { const StatistikScreen({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Statistik'))); }
class SetelanScreen extends StatelessWidget { const SetelanScreen({super.key}); @override Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Setelan'))); }

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  // Pastikan di sini memanggil const BerandaScreen(), bukan widget teks biasa!
  final List<Widget> _screens = [
    const BerandaScreen(), // <-- INI YANG HARUS DIGANTI
    const KalenderScreen(),
    const StatistikScreen(),
    const SetelanScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          elevation: 0,
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFD3E5D7), 
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          onDestinationSelected: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: AppColors.textSecondary),
              selectedIcon: Icon(Icons.home, color: AppColors.primary),
              label: 'Beranda',
            ),
            NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined, color: AppColors.textSecondary),
              selectedIcon: Icon(Icons.calendar_month, color: AppColors.primary),
              label: 'Kalender',
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined, color: AppColors.textSecondary),
              selectedIcon: Icon(Icons.bar_chart, color: AppColors.primary),
              label: 'Statistik',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined, color: AppColors.textSecondary),
              selectedIcon: Icon(Icons.settings, color: AppColors.primary),
              label: 'Setelan',
            ),
          ],
        ),
      ),
    );
  }
}