import 'package:flutter/material.dart';

import '../../../shared/widgets/bottom_navbar.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/models/campus_model.dart';
import '../../../shared/widgets/campus_card.dart';
import '../../campus/screens/campus_detail_screen.dart';
import '../../campus/screens/campus_screen.dart';
import '../../campus/widgets/campus_list_item.dart';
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
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF1E3A8A), // biru tua
              Color(0xFF2563EB), // biru brand
              Color(0xFF3B82F6), // biru medium
              Color(0xFF93C5FD), // biru muda
            ],
            stops: [0.0, 0.35, 0.65, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Orbs blur buat depth effect
            Positioned(
              top: -80,
              right: -60,
              child: _GradientOrb(
                size: 280,
                color: const Color(0xFF60A5FA).withValues(alpha: 0.35),
              ),
            ),
            Positioned(
              bottom: 120,
              left: -80,
              child: _GradientOrb(
                size: 240,
                color: const Color(0xFF1D4ED8).withValues(alpha: 0.4),
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * 0.4,
              right: -40,
              child: _GradientOrb(
                size: 180,
                color: const Color(0xFF93C5FD).withValues(alpha: 0.25),
              ),
            ),
            // Konten utama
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
                              builder: (_) => CampusDetailScreen(
                                campus: campus,
                              ),
                            ),
                          );
                        },
                        onSearch: () => _selectPage(1),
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
            // LiquidGlassNavBar — langsung masuk Stack (sudah Positioned)
            CampusBottomNavBar(
              currentIndex: _selectedPage,
              onTap: _selectPage,
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeContent extends StatefulWidget {
  const _HomeContent({required this.onOpenCampus, required this.onSearch});

  final ValueChanged<CampusModel> onOpenCampus;
  final VoidCallback onSearch;

  @override
  State<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<_HomeContent> {
  String _filter = 'Semua';

  @override
  Widget build(BuildContext context) {
    final campuses = _campuses;
    final visible = _filter == 'Semua'
        ? campuses
        : campuses.where((campus) => campus.type == _filter).toList();
    final featured = campuses.take(3).toList();

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CAMPUSFINDER',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.4,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'CAMPUSFINDER LIVE PREVIEW',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                          color: AppColors.ink,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.line),
                  ),
                  child: IconButton(
                    tooltip: 'Notifikasi',
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Belum ada notifikasi baru.'),
                      ),
                    ),
                    icon: const Icon(
                      Icons.notifications_none_rounded,
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Material(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                onTap: widget.onSearch,
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.line),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x0A172B4D),
                        blurRadius: 18,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: AppColors.mint,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: const Icon(
                          Icons.search_rounded,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Mau kuliah di mana?',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: AppColors.ink,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Cari nama kampus atau lokasinya',
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.tune_rounded,
                        color: AppColors.muted,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 88,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              children: [
                _CategoryChip(
                  label: 'Semua',
                  selected: _filter == 'Semua',
                  icon: Icons.explore_rounded,
                  onTap: () => setState(() => _filter = 'Semua'),
                ),
                _CategoryChip(
                  label: 'PTN',
                  selected: _filter == 'PTN',
                  icon: Icons.account_balance_rounded,
                  onTap: () => setState(() => _filter = 'PTN'),
                ),
                _CategoryChip(
                  label: 'PTS',
                  selected: _filter == 'PTS',
                  icon: Icons.school_rounded,
                  onTap: () => setState(() => _filter = 'PTS'),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 13),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Kampus unggulan',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                      color: AppColors.ink,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: widget.onSearch,
                  child: const Text('Lihat semua'),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 278,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: featured.length,
              separatorBuilder: (_, _) => const SizedBox(width: 13),
              itemBuilder: (context, index) {
                final campus = featured[index];
                return CampusCard(
                  campus: campus,
                  cardWidth: 260,
                  onTap: () => widget.onOpenCampus(campus),
                );
              },
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 8),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Jelajahi kampus',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                      color: AppColors.ink,
                    ),
                  ),
                ),
                Text(
                  '${visible.length} kampus',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (visible.isEmpty)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Belum ada kampus untuk kategori ini.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted),
              ),
            ),
          )
        else
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final campus = visible[index];
              return CampusListItem(
                campus: campus,
                onTap: () => widget.onOpenCampus(campus),
              );
            }, childCount: visible.length),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 112)),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(right: 10),
    child: Material(
      color: selected ? AppColors.ink : AppColors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: 82,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: selected ? AppColors.ink : AppColors.line,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 19,
                color: selected ? AppColors.white : AppColors.ink,
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: selected ? AppColors.white : AppColors.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

// Widget orb blur untuk depth effect di background gradient
class _GradientOrb extends StatelessWidget {
  final double size;
  final Color color;

  const _GradientOrb({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withValues(alpha: 0)],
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
    description: 'Universitas Indonesia adalah perguruan tinggi negeri tertua di Indonesia.',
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
