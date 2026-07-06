import 'package:flutter/material.dart';
import '../calendar/calendar_screen.dart';
import '../../core/constants/app_colors.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  // Data dummy untuk meniru tampilan presisi Figma (Juni 2026)
  final List<String> _daysOfWeek = ['M', 'S', 'S', 'R', 'K', 'J', 'S'];
  final List<int> _dates = [
    31, 1, 2, 3, 4, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30
  ]; // Disederhanakan untuk keperluan visualisasi mockup grid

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
          'YourDeadline',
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
          const Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(
                  'https://ui-avatars.com/api/?name=Azis&background=E4EDE7&color=1B3022'), // Placeholder Foto Profil
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Header Bulan & Navigasi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Juni 2026',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '4 tugas hari ini',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 14,
                        color: AppColors.textSecondary.withOpacity(0.8),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    _buildNavButton(Icons.chevron_left_rounded),
                    const SizedBox(width: 8),
                    _buildNavButton(Icons.chevron_right_rounded),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 2. Kalender Grid Box
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF2F1EC), // Warna latar sage lembut
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  // Baris Nama Hari
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: _daysOfWeek.map((day) {
                      return SizedBox(
                        width: 32,
                        child: Center(
                          child: Text(
                            day,
                            style: const TextStyle(
                              fontFamily: 'PlusJakartaSans',
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  // Grid Tanggal (Visualisasi Statis menyerupai desain)
                  _buildCalendarRow([
                    _buildDateCell('31', isFaded: true),
                    _buildDateCell('1'),
                    _buildDateCell('2', hasDot: true),
                    _buildDateCell('...'), // Spacer
                    _buildDateCell('18'),
                    _buildDateCell('19'),
                    _buildDateCell('20', isSelected: true),
                  ]),
                  const SizedBox(height: 16),
                  _buildCalendarRow([
                    _buildDateCell('21'),
                    _buildDateCell('22'),
                    _buildDateCell('23'),
                    _buildDateCell('24'),
                    _buildDateCell('25'),
                    _buildDateCell('26'),
                    _buildDateCell('27'),
                  ]),
                  const SizedBox(height: 16),
                  _buildCalendarRow([
                    _buildDateCell('28'),
                    _buildDateCell('29'),
                    _buildDateCell('30'),
                    const SizedBox(width: 32),
                    const SizedBox(width: 32),
                    const SizedBox(width: 32),
                    const SizedBox(width: 32),
                  ]),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // 3. Header Agenda
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'AGENDA 20 JUNI',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans',
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textSecondary,
                    letterSpacing: 1.0,
                  ),
                ),
                Icon(Icons.filter_list_rounded, color: AppColors.textSecondary.withOpacity(0.8), size: 22),
              ],
            ),
            const SizedBox(height: 16),

            // 4. Kartu Agenda Tugas
            _buildAgendaCard(
              title: 'Laporan PPB',
              badgeText: 'TINGGI',
              badgeColor: const Color(0xFF5A2D19), // Dark brown/red khas Figma
              badgeTextColor: const Color(0xFFE8C8B5),
              description: 'Finalisasi laporan akhir pengembangan perangkat bergerak untuk modul 4 & 5.',
              time: '14:00 - 16:30',
              filesCount: '2 File',
              showOptions: true,
            ),
            const SizedBox(height: 16),
            _buildAgendaCard(
              title: 'Review Jurnal',
              badgeText: 'RENDAH',
              badgeColor: const Color(0xFFD3E5D7), // Light green khas Figma
              badgeTextColor: const Color(0xFF4A7055),
              description: 'Membaca 3 jurnal sistem terdistribusi.',
              isCompleted: true, // Menampilkan ikon centang
            ),
            const SizedBox(height: 80), // Jarak untuk Floating Action Button
          ],
        ),
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 4,
        child: const Icon(Icons.add_rounded, size: 30),
      ),
    );
  }

  // Tombol navigasi bulan (< dan >)
  Widget _buildNavButton(IconData icon) {
    return Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(
        color: Color(0xFFF2F1EC),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.textPrimary, size: 20),
    );
  }

  // Baris Grid Kalender
  Widget _buildCalendarRow(List<Widget> children) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: children,
    );
  }

  // Sel Tanggal Kalender
  Widget _buildDateCell(String date, {bool isSelected = false, bool isFaded = false, bool hasDot = false}) {
    return SizedBox(
      width: 36,
      height: 42,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                date,
                style: TextStyle(
                  fontFamily: 'PlusJakartaSans',
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected
                      ? Colors.white
                      : (isFaded ? AppColors.textSecondary.withOpacity(0.4) : AppColors.textPrimary),
                ),
              ),
            ),
          ),
          if (hasDot) ...[
            const SizedBox(height: 2),
            Container(
              width: 4,
              height: 4,
              decoration: const BoxDecoration(
                color: Color(0xFF8B4513), // Warna dot merah kecoklatan
                shape: BoxShape.circle,
              ),
            ),
          ]
        ],
      ),
    );
  }

  // Kartu Detail Agenda
  Widget _buildAgendaCard({
    required String title,
    required String badgeText,
    required Color badgeColor,
    required Color badgeTextColor,
    required String description,
    String? time,
    String? filesCount,
    bool showOptions = false,
    bool isCompleted = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F1EC), // Warna latar abu-abu kehijauan yang sama dengan box kalender
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: badgeColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        badgeText,
                        style: TextStyle(
                          fontFamily: 'PlusJakartaSans',
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: badgeTextColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (showOptions)
                const Icon(Icons.more_vert_rounded, color: AppColors.textSecondary, size: 20),
              if (isCompleted)
                Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.textSecondary.withOpacity(0.5)),
                  ),
                  child: const Icon(Icons.check_rounded, size: 16, color: AppColors.textSecondary),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontFamily: 'PlusJakartaSans',
              fontSize: 14,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
          if (time != null || filesCount != null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                if (time != null) ...[
                  const Icon(Icons.access_time_rounded, size: 16, color: AppColors.textSecondary),
                  const SizedBox(width: 4),
                  Text(
                    time,
                    style: const TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 12,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
                if (time != null && filesCount != null) const SizedBox(width: 16),
                if (filesCount != null) ...[
                  const Icon(Icons.attach_file_rounded, size: 16, color: AppColors.textSecondary),
                  const SizedBox(width: 4),
                  Text(
                    filesCount,
                    style: const TextStyle(
                      fontFamily: 'PlusJakartaSans',
                      fontSize: 12,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}