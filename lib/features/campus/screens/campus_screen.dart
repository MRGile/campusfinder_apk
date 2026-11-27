import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../shared/models/campus_model.dart';
import '../widgets/campus_list_item.dart';
import 'campus_detail_screen.dart';

class CampusScreen extends StatefulWidget {
  const CampusScreen({super.key});
  @override
  State<CampusScreen> createState() => _CampusScreenState();
}

class _CampusScreenState extends State<CampusScreen> {
  String _selectedFilter = 'Semua';

  void _goToDetail(CampusModel campus) {
    Navigator.push(
        context, MaterialPageRoute(builder: (_) => CampusDetailScreen(campus: campus)));
  }

  @override
  Widget build(BuildContext context) {
    final campus1 = CampusModel(
        id: 'ui',
        name: 'Universitas Indonesia',
        shortName: 'UI',
        location: 'Depok, Jawa Barat',
        type: 'PTN',
        imageUrl: AppAssets.uiImage,
        totalPrograms: 291,
        accreditationScore: 95,
        accreditation: 'A',
        rating: 4.8,
        totalStudents: 45000,
        website: 'ui.ac.id',
        description: 'Universitas Indonesia adalah perguruan tinggi negeri tertua di Indonesia.',
        isFavorite: true);
    final campus2 = CampusModel(
        id: 'itb',
        name: 'Institut Teknologi Bandung',
        shortName: 'ITB',
        location: 'Bandung, Jawa Barat',
        type: 'PTN',
        imageUrl: AppAssets.itbImage,
        totalPrograms: 130,
        accreditationScore: 93,
        accreditation: 'A',
        rating: 4.9,
        totalStudents: 30000,
        website: 'itb.ac.id',
        description: 'Institut Teknologi Bandung adalah perguruan tinggi teknik terkemuka.',
        isFavorite: false);
    final campus3 = CampusModel(
        id: 'ugm',
        name: 'Universitas Gadjah Mada',
        shortName: 'UGM',
        location: 'Sleman, Yogyakarta',
        type: 'PTN',
        imageUrl: AppAssets.ugmImage,
        totalPrograms: 277,
        accreditationScore: 94,
        accreditation: 'A',
        rating: 4.8,
        totalStudents: 55000,
        website: 'ugm.ac.id',
        description: 'UGM adalah universitas penelitian di Yogyakarta.',
        isFavorite: false);
    final campus4 = CampusModel(
        id: 'undip',
        name: 'Universitas Diponegoro',
        shortName: 'UNDIP',
        location: 'Semarang, Jawa Tengah',
        type: 'PTN',
        imageUrl: AppAssets.undipImage,
        totalPrograms: 190,
        accreditationScore: 90,
        accreditation: 'A',
        rating: 4.6,
        totalStudents: 40000,
        website: 'undip.ac.id',
        description: 'Universitas Diponegoro adalah PTN di Semarang.',
        isFavorite: false);
    final campus5 = CampusModel(
        id: 'unair',
        name: 'Universitas Airlangga',
        shortName: 'UNAIR',
        location: 'Surabaya, Jawa Timur',
        type: 'PTN',
        imageUrl: AppAssets.unairImage,
        totalPrograms: 183,
        accreditationScore: 91,
        accreditation: 'A',
        rating: 4.7,
        totalStudents: 35000,
        website: 'unair.ac.id',
        description: 'Universitas Airlangga adalah PTN terkemuka di Surabaya.',
        isFavorite: false);
    final campus6 = CampusModel(
        id: 'its',
        name: 'Institut Teknologi Sepuluh Nopember',
        shortName: 'ITS',
        location: 'Surabaya, Jawa Timur',
        type: 'PTN',
        imageUrl: AppAssets.itsImage,
        totalPrograms: 118,
        accreditationScore: 89,
        accreditation: 'A',
        rating: 4.6,
        totalStudents: 25000,
        website: 'its.ac.id',
        description: 'ITS adalah perguruan tinggi teknik di Surabaya.',
        isFavorite: false);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // White top app bar — no gradient, no color
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.white,
            elevation: 0.5,
            shadowColor: AppColors.line,
            surfaceTintColor: AppColors.white,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded, color: AppColors.ink),
              onPressed: () => Navigator.maybePop(context),
            ),
            title: Text(
              'Daftar Kampus',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                fontSize: 18,
                color: AppColors.ink,
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: const Icon(Icons.tune_rounded, color: AppColors.ink),
                onPressed: () {},
              ),
            ],
          ),

          // Search bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search_rounded, color: AppColors.muted, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Cari kampus...',
                      style: GoogleFonts.poppins(fontSize: 14, color: AppColors.muted),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Filter chips row
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Row(
                children: [
                  _FilterChip(
                    label: 'Semua',
                    isSelected: _selectedFilter == 'Semua',
                    onTap: () => setState(() => _selectedFilter = 'Semua'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'PTN',
                    isSelected: _selectedFilter == 'PTN',
                    onTap: () => setState(() => _selectedFilter = 'PTN'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: 'PTS',
                    isSelected: _selectedFilter == 'PTS',
                    onTap: () => setState(() => _selectedFilter = 'PTS'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChipDropdown(
                    label: 'Semua Lokasi',
                    isSelected: false,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),

          // Campus list
          SliverToBoxAdapter(
              child: CampusListItem(campus: campus1, onTap: () => _goToDetail(campus1))),
          SliverToBoxAdapter(
              child: CampusListItem(campus: campus2, onTap: () => _goToDetail(campus2))),
          SliverToBoxAdapter(
              child: CampusListItem(campus: campus3, onTap: () => _goToDetail(campus3))),
          SliverToBoxAdapter(
              child: CampusListItem(campus: campus4, onTap: () => _goToDetail(campus4))),
          SliverToBoxAdapter(
              child: CampusListItem(campus: campus5, onTap: () => _goToDetail(campus5))),
          SliverToBoxAdapter(
              child: CampusListItem(campus: campus6, onTap: () => _goToDetail(campus6))),

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

// ── Filter chip (filled when selected, outlined otherwise) ───────────────────

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.line,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: isSelected ? AppColors.white : AppColors.muted,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}

// ── Filter chip with dropdown arrow ─────────────────────────────────────────

class _FilterChipDropdown extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChipDropdown({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.line,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: GoogleFonts.poppins(
                color: isSelected ? AppColors.white : AppColors.muted,
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 16,
              color: isSelected ? AppColors.white : AppColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}
