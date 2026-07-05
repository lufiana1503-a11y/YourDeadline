import 'package:flutter/material.dart';

// Placeholder untuk 4 halaman utama (nantinya dipisah ke file tersendiri)
class BerandaScreen extends StatelessWidget { const BerandaScreen({super.key}); @override Widget build(BuildContext context) => const Center(child: Text('Halaman Beranda')); }
class KalenderScreen extends StatelessWidget { const KalenderScreen({super.key}); @override Widget build(BuildContext context) => const Center(child: Text('Halaman Kalender')); }
class StatistikScreen extends StatelessWidget { const StatistikScreen({super.key}); @override Widget build(BuildContext context) => const Center(child: Text('Halaman Statistik')); }
class SetelanScreen extends StatelessWidget { const SetelanScreen({super.key}); @override Widget build(BuildContext context) => const Center(child: Text('Halaman Setelan')); }

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const BerandaScreen(),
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
          border: Border(
            top: BorderSide(color: Colors.grey.shade200, width: 1),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFD0E7D2), // Warna pill hijau muda saat aktif
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: Colors.black54),
              selectedIcon: Icon(Icons.home, color: Color(0xFF1B3322)),
              label: 'Beranda',
            ),
            NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined, color: Colors.black54),
              selectedIcon: Icon(Icons.calendar_month, color: Color(0xFF1B3322)),
              label: 'Kalender',
            ),
            NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined, color: Colors.black54),
              selectedIcon: Icon(Icons.bar_chart, color: Color(0xFF1B3322)),
              label: 'Statistik',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined, color: Colors.black54),
              selectedIcon: Icon(Icons.settings, color: Color(0xFF1B3322)),
              label: 'Setelan',
            ),
          ],
        ),
      ),
    );
  }
}