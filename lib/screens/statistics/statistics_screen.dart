import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../statistics/statistics_screen.dart';
import '../../core/constants/app_colors.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu_rounded, color: AppColors.textPrimary, size: 28),
          onPressed: () {},
        ),
        title: const Text(
          'YourProgress',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary, size: 28),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'STATISTIK KAMU',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textSecondary.withOpacity(0.8),
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Your Progress',
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 24),

              // 1. Grid 4 Card Ringkasan Utama
              Row(
                children: [
                  Expanded(
                    child: _buildStatSummaryCard(
                      icon: Icons.assignment_outlined,
                      title: 'Total',
                      value: '10',
                      subTitle: 'Tugas',
                      bgColor: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatSummaryCard(
                      icon: Icons.check_circle_outline_rounded,
                      title: 'Selesai',
                      value: '6',
                      subTitle: 'Berhasil',
                      bgColor: const Color(0xFFD3E5D7), // Soft Sage tint
                      valueColor: AppColors.primary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildStatSummaryCard(
                      icon: Icons.more_horiz_rounded,
                      title: 'Sisa',
                      value: '4',
                      subTitle: 'Progres',
                      bgColor: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildStatSummaryCard(
                      icon: Icons.priority_high_rounded,
                      title: 'Urgent',
                      value: '2',
                      subTitle: 'Segera',
                      bgColor: const Color(0xFFFDEBE6), // Soft Orange tint
                      valueColor: AppColors.accent,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // 2. Completion Overview Chart Card
              _buildCompletionOverviewCard(),
              const SizedBox(height: 20),

              // 3. Card Motivasi Hijau Tua
              _buildFokusMotivationCard(),
              const SizedBox(height: 20),

              // 4. Card Quotes Estetik Minimalis
              _buildQuotesCard(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // Builder Ringkasan Card Atas
  Widget _buildStatSummaryCard({
    required IconData icon,
    required String title,
    required String value,
    required String subTitle,
    required Color bgColor,
    Color valueColor = AppColors.textPrimary,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.between,
            children: [
              Icon(icon, color: AppColors.textSecondary, size: 20),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subTitle,
            style: const TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  // Card Progress Lingkaran (Completion Overview)
  Widget _buildCompletionOverviewCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Completion Overview',
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: CircularPercentIndicator(
              radius: 68.0,
              lineWidth: 12.0,
              animation: true,
              percent: 0.6, // Sesuai desain (60%)
              circularStrokeCap: CircularStrokeCap.round,
              progressColor: AppColors.primary,
              backgroundColor: const Color(0xFFEFEFEA),
              center: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "60%",
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                      letterSpacing: -1,
                    ),
                  ),
                  Text(
                    "Selesai",
                    style: TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Legenda Warna Chart
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Icon(Icons.circle, size: 10, color: AppColors.primary),
                  SizedBox(width: 6),
                  Text(
                    'Selesai (6)',
                    style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 13, color: AppColors.textSecondary),
                  ),
                ],
              ),
              SizedBox(width: 24),
              Row(
                children: [
                  Icon(Icons.circle, size: 10, color: Color(0xFFEFEFEA)),
                  SizedBox(width: 6),
                  Text(
                    'Sisa (4)',
                    style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 13, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }

  // Card Motivasi Hijau
  Widget _buildFokusMotivationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary, // Deep Sage Green asli proyek Anda
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Terus Pertahankan Fokusmu!',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Kamu sudah menyelesaikan lebih dari setengah tugas minggu ini.',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 13,
                    color: Colors.white70,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: Color(0xFFD3E5D7),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.potted_plant_rounded, color: AppColors.primary, size: 28),
          ),
        ],
      ),
    );
  }

  // Card Kutipan Quotes Estetik
  Widget _buildQuotesCard() {
    return Container(
      width: double.infinity,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFF162419), // Nuansa sangat teduh
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1545241047-6083a3684587?q=80&w=600'), // Gambar placeholder tanaman estetik gelap
          fit: BoxFit.cover,
          opacity: 0.35, // Membuat teks quote tetap kontras dan terbaca jelas
        ),
      ),
      child: const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: Text(
            '"Organisasi adalah kunci dari ketenangan pikiran."',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 14,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w500,
              color: Colors.whiteE0,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
    );
  }
}