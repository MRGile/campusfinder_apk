import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../shared/models/campus_model.dart';
import 'campus_detail_screen.dart';

class CampusScreen extends StatefulWidget {
  const CampusScreen({super.key});

  @override
  State<CampusScreen> createState() => _CampusScreenState();
}

class _CampusScreenState extends State<CampusScreen> {
  String _selectedFilter = 'Semua';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _goToDetail(CampusModel campus) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => CampusDetailScreen(campus: campus)),
    );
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

    final campuses = [campus1, campus2, campus3, campus4, campus5, campus6];
    final filteredCampuses = campuses.where((campus) {
      final matchesType =
          _selectedFilter == 'Semua' || campus.type == _selectedFilter;
      final query = _searchQuery.toLowerCase().trim();
      final matchesSearch = query.isEmpty ||
          campus.name.toLowerCase().contains(query) ||
          campus.shortName.toLowerCase().contains(query) ||
          campus.location.toLowerCase().contains(query);
      return matchesType && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            automaticallyImplyLeading: false,
            backgroundColor: AppColors.white,
            surfaceTintColor: AppColors.white,
            elevation: 0,
            titleSpacing: 20,
            title: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.school_rounded,
                    color: AppColors.primary,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Daftar Kampus',
                  style: GoogleFonts.poppins(
                    color: AppColors.ink,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.tune_rounded,
                    color: AppColors.ink,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Temukan Kampus Impianmu',
                    style: GoogleFonts.poppins(
                      color: AppColors.ink,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Cari dan kenali perguruan tinggi yang sesuai dengan minatmu.',
                    style: GoogleFonts.poppins(
                      color: AppColors.muted,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.line),
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) =>
                          setState(() => _searchQuery = value),
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: AppColors.ink,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Cari nama atau lokasi kampus...',
                        hintStyle: GoogleFonts.poppins(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: AppColors.muted,
                          size: 21,
                        ),
                        suffixIcon: _searchQuery.isEmpty
                            ? null
                            : IconButton(
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _searchQuery = '');
                                },
                                icon: const Icon(
                                  Icons.close_rounded,
                                  size: 18,
                                  color: AppColors.muted,
                                ),
                              ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
              child: Row(
                children: [
                  Text(
                    'Jelajahi Kampus',
                    style: GoogleFonts.poppins(
                      color: AppColors.ink,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${filteredCampuses.length} kampus',
                    style: GoogleFonts.poppins(
                      color: AppColors.muted,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _CampusFilterChip(
                    label: 'Semua',
                    selected: _selectedFilter == 'Semua',
                    onTap: () => setState(() => _selectedFilter = 'Semua'),
                  ),
                  const SizedBox(width: 8),
                  _CampusFilterChip(
                    label: 'PTN',
                    selected: _selectedFilter == 'PTN',
                    onTap: () => setState(() => _selectedFilter = 'PTN'),
                  ),
                  const SizedBox(width: 8),
                  _CampusFilterChip(
                    label: 'PTS',
                    selected: _selectedFilter == 'PTS',
                    onTap: () => setState(() => _selectedFilter = 'PTS'),
                  ),
                ],
              ),
            ),
          ),

          if (filteredCampuses.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 54, 24, 80),
                child: Column(
                  children: [
                    Icon(
                      Icons.search_off_rounded,
                      size: 46,
                      color: AppColors.muted.withValues(alpha: 0.65),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Kampus tidak ditemukan',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Coba kata kunci atau filter yang berbeda.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 120),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final campus = filteredCampuses[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _CampusCard(
                        campus: campus,
                        onTap: () => _goToDetail(campus),
                      ),
                    );
                  },
                  childCount: filteredCampuses.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CampusFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CampusFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.line,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: selected ? AppColors.white : AppColors.muted,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _CampusCard extends StatelessWidget {
  final CampusModel campus;
  final VoidCallback onTap;

  const _CampusCard({
    required this.campus,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.line),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 92,
                  height: 92,
                  child: Image.network(
                    campus.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      child: const Icon(
                        Icons.account_balance_rounded,
                        color: AppColors.primary,
                        size: 32,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.09),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            campus.type,
                            style: GoogleFonts.poppins(
                              color: AppColors.primary,
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFFFB547),
                          size: 15,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          campus.rating.toString(),
                          style: GoogleFonts.poppins(
                            color: AppColors.ink,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(
                      campus.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        color: AppColors.ink,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: AppColors.muted,
                          size: 13,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            campus.location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              color: AppColors.muted,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        const Icon(
                          Icons.verified_rounded,
                          color: AppColors.primary,
                          size: 13,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Akreditasi ${campus.accreditation}',
                          style: GoogleFonts.poppins(
                            color: AppColors.muted,
                            fontSize: 9,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: AppColors.primary,
                          size: 16,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
