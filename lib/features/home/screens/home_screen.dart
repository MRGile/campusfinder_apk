
import 'package:flutter/material.dart';

import '../../../shared/widgets/bottom_navbar.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/models/campus_model.dart';
import '../../campus/screens/campus_detail_screen.dart';
import '../../campus/screens/campus_screen.dart';
import '../../favorite/screens/favorite_screen.dart';
import '../../major/screens/major_screen.dart';
import '../../profile/screens/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedPage = 0;

  void _selectPage(int page) => setState(() => _selectedPage = page);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: Stack(
        children: [
          Positioned.fill(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1120),
                child: IndexedStack(
                  index: _selectedPage,
                  children: [
                    _HomeContent(
                      onOpenCampus: (campus) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CampusDetailScreen(campus: campus),
                          ),
                        );
                      },
                      onSearch: () => _selectPage(1),
                      onNavigate: _selectPage,
                    ),
                    const CampusScreen(),
                    const MajorScreen(),
                    const FavoriteScreen(),
                    const ProfileScreen(),
                  ],
                ),
              ),
            ),
          ),
          CampusBottomNavBar(
            currentIndex: _selectedPage,
            onTap: _selectPage,
          ),
        ],
      ),
    );
  }
}

class _HomeContent extends StatefulWidget {
  const _HomeContent({
    required this.onOpenCampus,
    required this.onSearch,
    required this.onNavigate,
  });

  final ValueChanged<CampusModel> onOpenCampus;
  final VoidCallback onSearch;
  final ValueChanged<int> onNavigate;

  @override
  State<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<_HomeContent> {
  String _filter = 'Semua';

  @override
  Widget build(BuildContext context) {
    final visibleCampuses = _filter == 'Semua'
        ? _campuses
        : _campuses.where((campus) => campus.type == _filter).toList();

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // BLUE HEADER: LOGO, GREETING, AND SEARCH BAR
        SliverToBoxAdapter(
          child: Container(
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 22,
              20,
              25,
            ),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF174FCB),
                  Color(0xFF3478F6),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(28),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // BRAND HEADER
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.school_rounded,
                        color: Colors.white,
                        size: 23,
                      ),
                    ),
                    const SizedBox(width: 11),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CampusFinder',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Temukan kampus impianmu',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Material(
                      color: Colors.white.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(13),
                      child: InkWell(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Belum ada notifikasi baru.'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(13),
                        child: const SizedBox(
                          width: 42,
                          height: 42,
                          child: Icon(
                            Icons.notifications_none_rounded,
                            color: Colors.white,
                            size: 21,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 27),

                // GREETING
                const Text(
                  'Halo, calon mahasiswa! 👋',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Mau cari kampus dan jurusan apa hari ini?',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 18),

                // SEARCH BAR
                Material(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    onTap: widget.onSearch,
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      height: 52,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.search_rounded,
                            color: Color(0xFF3478F6),
                            size: 21,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Cari kampus, jurusan, atau lokasi',
                              style: TextStyle(
                                color: AppColors.muted,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.tune_rounded,
                            color: AppColors.muted,
                            size: 19,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // QUICK MENU
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 23, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: _QuickMenuItem(
                    icon: Icons.account_balance_rounded,
                    label: 'Kampus',
                    onTap: () => widget.onNavigate(1),
                  ),
                ),
                Expanded(
                  child: _QuickMenuItem(
                    icon: Icons.menu_book_rounded,
                    label: 'Jurusan',
                    onTap: () => widget.onNavigate(2),
                  ),
                ),
                Expanded(
                  child: _QuickMenuItem(
                    icon: Icons.compare_arrows_rounded,
                    label: 'Bandingkan',
                    onTap: () => widget.onNavigate(1),
                  ),
                ),
                Expanded(
                  child: _QuickMenuItem(
                    icon: Icons.favorite_rounded,
                    label: 'Favorit',
                    onTap: () => widget.onNavigate(3),
                  ),
                ),
              ],
            ),
          ),
        ),

        // PROMOTIONAL BANNER
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 23, 20, 0),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(19),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'LANGKAH PERTAMAMU',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Temukan kampus\nyang cocok untukmu.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            height: 1.25,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () => widget.onNavigate(1),
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 8,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9),
                            ),
                          ),
                          child: const Text(
                            'Jelajahi sekarang',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.school_rounded,
                    color: Colors.white.withValues(alpha: 0.2),
                    size: 88,
                  ),
                ],
              ),
            ),
          ),
        ),

        // RECOMMENDED CAMPUS TITLE
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 13),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rekomendasi kampus',
                        style: TextStyle(
                          color: AppColors.ink,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Pilihan kampus untuk kamu jelajahi',
                        style: TextStyle(
                          color: AppColors.muted,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () => widget.onNavigate(1),
                  child: const Text(
                    'Lihat semua',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // CAMPUS FILTER
        SliverToBoxAdapter(
          child: SizedBox(
            height: 34,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              children: [
                _FilterChip(
                  label: 'Semua',
                  selected: _filter == 'Semua',
                  onTap: () => setState(() => _filter = 'Semua'),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'PTN',
                  selected: _filter == 'PTN',
                  onTap: () => setState(() => _filter = 'PTN'),
                ),
                const SizedBox(width: 8),
                _FilterChip(
                  label: 'PTS',
                  selected: _filter == 'PTS',
                  onTap: () => setState(() => _filter = 'PTS'),
                ),
              ],
            ),
          ),
        ),

        if (visibleCampuses.isEmpty)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Belum ada kampus untuk kategori ini.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 12,
                ),
              ),
            ),
          )
        else
          SliverToBoxAdapter(
            child: SizedBox(
              height: 218,
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 13, 20, 0),
                scrollDirection: Axis.horizontal,
                itemCount: visibleCampuses.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final campus = visibleCampuses[index];
                  return _CampusHorizontalCard(
                    campus: campus,
                    onTap: () => widget.onOpenCampus(campus),
                  );
                },
              ),
            ),
          ),

        const SliverToBoxAdapter(
          child: SizedBox(height: 120),
        ),
      ],
    );
  }
}

class _QuickMenuItem extends StatelessWidget {
  const _QuickMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Column(
          children: [
            Container(
              width: 51,
              height: 51,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.09),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: 23,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.ink,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CampusHorizontalCard extends StatelessWidget {
  const _CampusHorizontalCard({
    required this.campus,
    required this.onTap,
  });

  final CampusModel campus;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 205,
      child: Material(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: 112,
                    width: double.infinity,
                    child: Image.asset(
                      campus.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: AppColors.primary.withValues(alpha: 0.08),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.account_balance_rounded,
                            color: AppColors.primary,
                            size: 36,
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Text(
                        campus.type,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(11, 9, 11, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        campus.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.ink,
                          fontSize: 11,
                          height: 1.25,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            color: AppColors.muted,
                            size: 12,
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              campus.location,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: AppColors.muted,
                                fontSize: 9,
                              ),
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: AppColors.primary,
                            size: 14,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primary : AppColors.white,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.line,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? Colors.white : AppColors.muted,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

final List<CampusModel> _campuses = [
  CampusModel(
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
    description:
        'Universitas Indonesia adalah perguruan tinggi negeri tertua di Indonesia.',
    isFavorite: true,
  ),
  CampusModel(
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
    description:
        'Institut Teknologi Bandung adalah perguruan tinggi teknik terkemuka.',
  ),
  CampusModel(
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
  ),
  CampusModel(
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
  ),
  CampusModel(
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
  ),
  CampusModel(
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
  ),
];
