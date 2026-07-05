import 'package:flutter/material.dart';

class BerandaScreen extends StatelessWidget {
  const BerandaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F6), // Broken white background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Color(0xFF1B3322)),
          onPressed: () {},
        ),
        title: const Text(
          'YourDeadline',
          style: TextStyle(
            color: Color(0xFF1B3322),
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined, color: Color(0xFF1B3322)),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Header Salam
            const Row(
              children: [
                Text(
                  'Halo, Azis! ',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                Text('👋', style: TextStyle(fontSize: 24)),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Mari selesaikan targetmu hari ini dengan tenang.',
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 24),

            // 2. Card: Today's Focus
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFEFEFEA)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.between,
                    children: [
                      Text(
                        "TODAY'S FOCUS",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey.shade400,
                          letterSpacing: 1.0,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFBEBE6), // soft orange tint
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          '0 Deadlines',
                          style: TextStyle(fontSize: 11, color: Color(0xFFC87A60), fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Ilustrasi Gadget/Tanaman (Placeholder menggunakan Container)
                  Container(
                    height: 140,
                    width: 140,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2ECE6), // Sage green background untuk image placeholder
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.spa_outlined, size: 50, color: Color(0xFF1B3322)),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Semua Terkendali',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1B3322)),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Belum ada deadline mendesak hari ini.\nNikmati waktumu!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13, color: Colors.black45, height: 1.4),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 3. Card: Weekly Progress
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFEFEFEA)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "WEEKLY PROGRESS",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade400,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Indikator Progress Lingkaran
                  Center(
                    child: SizedBox(
                      width: 110,
                      height: 110,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 110,
                            height: 110,
                            child: CircularProgressIndicator(
                              value: 0.8, // 80% progress
                              strokeWidth: 10,
                              backgroundColor: Colors.grey.shade100,
                              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF1B3322)),
                            ),
                          ),
                          const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '80%',
                                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
                              ),
                              Text(
                                'Selesai',
                                style: TextStyle(fontSize: 11, color: Colors.black45),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Center(
                    child: Text(
                      'Kamu lebih produktif 12% dari minggu lalu!',
                      style: TextStyle(fontSize: 13, color: Colors.black54, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 4. Section: Daftar Tugas
            Row(
              mainAxisAlignment: MainAxisAlignment.between,
              children: [
                const Text(
                  'Daftar Tugas',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Lihat Semua',
                    style: TextStyle(color: Colors.black45, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Dotted/Dashed Empty State Area
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(16),
                // Untuk efek border putus-putus murni biasanya menggunakan package 'dotted_border'.
                // Di sini kita gunakan border tipis halus sebagai alternatif default Flutter.
                border: Border.all(
                  color: Colors.grey.shade300,
                  style: BorderStyle.solid, 
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.assignment_late_outlined, color: Colors.grey.shade400, size: 28),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Belum ada tugas',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 4),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      'Klik tombol (+) untuk mulai merencanakan hari.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: Colors.black38, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 80), // Jarak tambahan agar tidak tertutup FAB
          ],
        ),
      ),
      
      // Floating Action Button (+) khas desain Figma
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Aksi membuka halaman Create New Task
        },
        backgroundColor: const Color(0xFF1B3322),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}