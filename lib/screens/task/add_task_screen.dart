import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String _selectedPriority = 'MEDIUM'; // Default priority sesuai desain

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Tugas Baru',
          style: TextStyle(
            fontFamily: 'PlusJakartaSans',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Input Judul Tugas
                _buildSectionLabel('JUDUL TUGAS'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _titleController,
                  style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 16, color: AppColors.textPrimary),
                  decoration: _buildInputDecoration('Misal: Laporan Pemrograman Perangkat Bergerak'),
                  validator: (v) => v == null || v.trim().isEmpty ? 'Judul tidak boleh kosong' : null,
                ),
                const SizedBox(height: 24),

                // 2. Input Deskripsi
                _buildSectionLabel('DESKRIPSI'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _descController,
                  maxLines: 4,
                  style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 15, color: AppColors.textPrimary),
                  decoration: _buildInputDecoration('Tambahkan catatan detail tugas di sini...'),
                ),
                const SizedBox(height: 24),

                // 3. Pilihan Tenggat Waktu (Date & Time Picker Row)
                _buildSectionLabel('TENGGAT WAKTU'),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: _pickDate,
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.calendar_month_outlined, color: AppColors.textSecondary, size: 20),
                              const SizedBox(width: 10),
                              Text(
                                _selectedDate == null 
                                    ? 'Pilih Tanggal' 
                                    : "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}",
                                style: TextStyle(
                                  fontFamily: 'PlusJakartaSans',
                                  color: _selectedDate == null ? Colors.black26 : AppColors.textPrimary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: InkWell(
                        onTap: _pickTime,
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.access_time_rounded, color: AppColors.textSecondary, size: 20),
                              const SizedBox(width: 10),
                              Text(
                                _selectedTime == null 
                                    ? 'Pilih Jam' 
                                    : _selectedTime!.format(context),
                                style: TextStyle(
                                  fontFamily: 'PlusJakartaSans',
                                  color: _selectedTime == null ? Colors.black26 : AppColors.textPrimary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // 4. Selektor Tingkat Prioritas (Low, Medium, High)
                _buildSectionLabel('TINGKAT PRIORITAS'),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _buildPriorityButton('LOW', const Color(0xFFD3E5D7), const Color(0xFF4A7055)),
                    const SizedBox(width: 12),
                    _buildPriorityButton('MEDIUM', const Color(0xFFFBEBE6), const Color(0xFFC87A60)),
                    const SizedBox(width: 12),
                    _buildPriorityButton('HIGH', const Color(0xFFFADBD8), const Color(0xFFC0392B)),
                  ],
                ),
                const SizedBox(height: 40),

                // 5. Tombol Utama Simpan Tugas
                SizedBox(
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // Logika penyimpanan atau pemanggilan BLoC/Provider terintegrasi
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Tugas baru berhasil ditambahkan!'),
                            backgroundColor: AppColors.primary,
                          ),
                        );
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: const Text(
                      'Buat Tugas Sekarang',
                      style: TextStyle(
                        fontFamily: 'PlusJakartaSans',
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Text(
      label,
      style: TextStyle(
        fontFamily: 'PlusJakartaSans',
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: AppColors.textSecondary.withOpacity(0.8),
        letterSpacing: 1.0,
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontFamily: 'PlusJakartaSans', color: Colors.black26, fontSize: 14),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.all(16),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.border)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
    );
  }

  Widget _buildPriorityButton(String label, Color bgTint, Color textTint) {
    bool isSelected = _selectedPriority == label;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedPriority = label;
          });
        },
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? textTint : bgTint.withOpacity(0.4),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isSelected ? textTint : bgTint, width: 1.5),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontFamily: 'PlusJakartaSans',
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : textTint,
              ),
            ),
          ),
        ),
      ),
    );
  }
}