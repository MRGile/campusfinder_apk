import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/models/major_model.dart';
import '../widgets/major_list_item.dart';

class MajorScreen extends StatefulWidget {
  const MajorScreen({super.key});
  @override
  State<MajorScreen> createState() => _MajorScreenState();
}

class _MajorScreenState extends State<MajorScreen> {
  String _selectedCategory = 'Semua';

  @override
  Widget build(BuildContext context) {
    // Major data matching the design
    final major1 = MajorModel(
      id: 'm1',
      name: 'Informatika',
      faculty: 'Fakultas Ilmu Komputer',
      campus: 'Universitas Indonesia',
      campusShortName: 'UI',
      description: 'Mempelajari ilmu komputer, algoritma, pemrograman, dan pengembangan perangkat lunak.',
      quota: 120,
      accreditation: 'A',
      rating: 4.9,
      category: 'Teknologi',
      iconEmoji: '💻',
    );
    final major2 = MajorModel(
      id: 'm2',
      name: 'Sistem Informasi',
      faculty: 'Fakultas Ilmu Komputer',
      campus: 'Universitas Gadjah Mada',
      campusShortName: 'UGM',
      description: 'Mempelajari sistem informasi, basis data, dan manajemen teknologi informasi.',
      quota: 100,
      accreditation: 'A',
      rating: 4.7,
      category: 'Teknologi',
      iconEmoji: '🖥️',
    );
    final major3 = MajorModel(
      id: 'm3',
      name: 'Teknik Elektro',
      faculty: 'Fakultas Teknik',
      campus: 'Institut Teknologi Bandung',
      campusShortName: 'ITB',
      description: 'Mempelajari rangkaian listrik, elektronika, dan sistem tenaga elektrik.',
      quota: 90,
      accreditation: 'A',
      rating: 4.8,
      category: 'Teknologi',
      iconEmoji: '⚡',
    );
    final major4 = MajorModel(
      id: 'm4',
      name: 'Kedokteran',
      faculty: 'Fakultas Kedokteran',
      campus: 'Universitas Indonesia',
      campusShortName: 'UI',
      description: 'Mempelajari ilmu kedokteran, kesehatan manusia, dan praktik medis klinis.',
      quota: 60,
      accreditation: 'A',
      rating: 4.9,
      category: 'Kesehatan',
      iconEmoji: '🏥',
    );
    final major5 = MajorModel(
      id: 'm5',
      name: 'Ilmu Komunikasi',
      faculty: 'Fakultas Ilmu Sosial',
      campus: 'Universitas Gadjah Mada',
      campusShortName: 'UGM',
      description: 'Mempelajari komunikasi massa, hubungan masyarakat, dan media digital.',
      quota: 100,
      accreditation: 'A',
      rating: 4.6,
      category: 'Sosial',
      iconEmoji: '📢',
    );
    final major6 = MajorModel(
      id: 'm6',
      name: 'Manajemen Bisnis',
      faculty: 'Fakultas Ekonomi & Bisnis',
      campus: 'Universitas Indonesia',
      campusShortName: 'UI',
      description: 'Mempelajari strategi bisnis, manajemen organisasi, dan kepemimpinan perusahaan.',
      quota: 150,
      accreditation: 'A',
      rating: 4.7,
      category: 'Bisnis',
      iconEmoji: '📊',
    );

    final allMajors = [major1, major2, major3, major4, major5, major6];
    final filtered = _selectedCategory == 'Semua'
        ? allMajors
        : allMajors.where((m) => m.category == _selectedCategory).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top app bar — white background
            Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded,
                        color: Color(0xFF1E293B)),
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                  const Expanded(
                    child: Text(
                      'Daftar Jurusan',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.tune_rounded,
                        color: Color(0xFF1E293B)),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            // Search bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.07),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search_rounded,
                        color: Color(0xFF94A3B8), size: 20),
                    SizedBox(width: 10),
                    Text(
                      'Cari jurusan...',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Filter chips
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                children: [
                  _CategoryChip(
                    label: 'Semua',
                    isSelected: _selectedCategory == 'Semua',
                    onTap: () => setState(() => _selectedCategory = 'Semua'),
                  ),
                  const SizedBox(width: 8),
                  _CategoryChip(
                    label: 'Teknologi',
                    isSelected: _selectedCategory == 'Teknologi',
                    onTap: () =>
                        setState(() => _selectedCategory = 'Teknologi'),
                  ),
                  const SizedBox(width: 8),
                  _CategoryChip(
                    label: 'Sains',
                    isSelected: _selectedCategory == 'Sains',
                    onTap: () => setState(() => _selectedCategory = 'Sains'),
                  ),
                  const SizedBox(width: 8),
                  _CategoryChip(
                    label: 'Sosial',
                    isSelected: _selectedCategory == 'Sosial',
                    onTap: () => setState(() => _selectedCategory = 'Sosial'),
                  ),
                  const SizedBox(width: 8),
                  _CategoryChip(
                    label: 'Bisnis',
                    isSelected: _selectedCategory == 'Bisnis',
                    onTap: () => setState(() => _selectedCategory = 'Bisnis'),
                  ),
                  const SizedBox(width: 8),
                  _CategoryChip(
                    label: 'Kesehatan',
                    isSelected: _selectedCategory == 'Kesehatan',
                    onTap: () =>
                        setState(() => _selectedCategory = 'Kesehatan'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 4),

            // Major list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 24),
                itemCount: filtered.length,
                itemBuilder: (context, index) =>
                    MajorListItem(major: filtered[index]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : const Color(0xFFCBD5E1),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : const Color(0xFF64748B),
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
