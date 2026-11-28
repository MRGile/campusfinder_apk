import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../shared/models/campus_model.dart';
import '../../campus/screens/campus_detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  bool _fav1 = true;
  bool _fav2 = true;

  void _goToDetail(CampusModel campus) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CampusDetailScreen(campus: campus),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favCampus1 = CampusModel(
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
      isFavorite: _fav1,
    );

    final favCampus2 = CampusModel(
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
      description:
          'Universitas Gadjah Mada adalah universitas negeri penelitian di Yogyakarta.',
      isFavorite: _fav2,
    );

    final campusCount = (_fav1 ? 1 : 0) + (_fav2 ? 1 : 0);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: _FavoriteHeader(
                campusCount: campusCount,
                onNotificationTap: () {},
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 14),
                child: Row(
                  children: [
                    const Expanded(
                      child: _SectionHeading(
                        title: 'Kampus Favorit',
                        subtitle: 'Kampus yang sudah kamu simpan',
                      ),
                    ),
                    _CountBadge(count: campusCount),
                  ],
                ),
              ),
            ),
            if (campusCount == 0)
              const SliverToBoxAdapter(
                child: _EmptyFavoriteSection(
                  icon: Icons.account_balance_rounded,
                  title: 'Belum ada kampus favorit',
                  subtitle: 'Simpan kampus yang menarik perhatianmu.',
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      if (_fav1)
                        _CampusFavoriteCard(
                          campus: favCampus1,
                          onTap: () => _goToDetail(favCampus1),
                          onFavorite: () => setState(() => _fav1 = false),
                        ),
                      if (_fav1 && _fav2) const SizedBox(height: 12),
                      if (_fav2)
                        _CampusFavoriteCard(
                          campus: favCampus2,
                          onTap: () => _goToDetail(favCampus2),
                          onFavorite: () => setState(() => _fav2 = false),
                        ),
                    ],
                  ),
                ),
              ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 26, 20, 14),
                child: Row(
                  children: [
                    const Expanded(
                      child: _SectionHeading(
                        title: 'Jurusan Favorit',
                        subtitle: 'Jurusan yang ingin kamu pelajari',
                      ),
                    ),
                    const _CountBadge(count: 2),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  const [
                    _FavMajorItem(
                      emoji: '💻',
                      name: 'Teknik Informatika',
                      campus: 'Universitas Indonesia',
                      category: 'Teknologi',
                    ),
                    SizedBox(height: 12),
                    _FavMajorItem(
                      emoji: '🏥',
                      name: 'Kedokteran',
                      campus: 'Universitas Gadjah Mada',
                      category: 'Kesehatan',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FavoriteHeader extends StatelessWidget {
  final int campusCount;
  final VoidCallback onNotificationTap;

  const _FavoriteHeader({
    required this.campusCount,
    required this.onNotificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.of(context).padding.top + 22,
        20,
        25,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF174FCB), Color(0xFF3478F6)],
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CampusFinder',
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Temukan kampus impianmu',
                      style: GoogleFonts.poppins(
                        color: Colors.white.withValues(alpha: 0.75),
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
                  onTap: onNotificationTap,
                  borderRadius: BorderRadius.circular(13),
                  child: const SizedBox(
                    width: 42,
                    height: 42,
                    child: Icon(
                      Icons.notifications_none_rounded,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 27),
          Text(
            'Koleksi Pilihanmu',
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            'Semua kampus dan jurusan yang kamu tandai ada di sini.',
            style: GoogleFonts.poppins(
              color: Colors.white.withValues(alpha: 0.82),
              fontSize: 12,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 19),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.13),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.favorite_rounded,
                  color: Color(0xFFFFD6DF),
                  size: 21,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '$campusCount kampus tersimpan',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Icon(
                  Icons.bookmark_added_rounded,
                  color: Colors.white,
                  size: 19,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeading({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            color: const Color(0xFF1E2D45),
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: GoogleFonts.poppins(
            color: const Color(0xFF8995A7),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _CountBadge extends StatelessWidget {
  final int count;

  const _CountBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$count item',
        style: GoogleFonts.poppins(
          color: AppColors.primary,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _CampusFavoriteCard extends StatelessWidget {
  final CampusModel campus;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const _CampusFavoriteCard({
    required this.campus,
    required this.onTap,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFE9EEF5)),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Image.asset(
                  campus.imageUrl,
                  width: 94,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 94,
                    height: 100,
                    color: const Color(0xFFEAF1FF),
                    child: const Icon(
                      Icons.account_balance_rounded,
                      color: Color(0xFF3975E8),
                      size: 34,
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
                        _SmallTag(label: campus.type),
                        const Spacer(),
                        InkWell(
                          onTap: onFavorite,
                          borderRadius: BorderRadius.circular(20),
                          child: const Padding(
                            padding: EdgeInsets.all(4),
                            child: Icon(
                              Icons.favorite_rounded,
                              color: Color(0xFFE85B78),
                              size: 19,
                            ),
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
                        color: const Color(0xFF25344B),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        height: 1.35,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          color: Color(0xFF8995A7),
                          size: 13,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            campus.location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.poppins(
                              color: const Color(0xFF8995A7),
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFF5B942),
                          size: 15,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          campus.rating.toString(),
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF53627A),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 9),
                        Text(
                          'Akreditasi ${campus.accreditation}',
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF3975E8),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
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

class _SmallTag extends StatelessWidget {
  final String label;

  const _SmallTag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF1FF),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          color: const Color(0xFF3471DE),
          fontSize: 9,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _FavMajorItem extends StatelessWidget {
  final String emoji;
  final String name;
  final String campus;
  final String category;

  const _FavMajorItem({
    required this.emoji,
    required this.name,
    required this.campus,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE9EEF5)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(
              emoji,
              style: const TextStyle(fontSize: 23),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF25344B),
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  campus,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF8995A7),
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 7),
                _SmallTag(label: category),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.favorite_rounded,
            color: Color(0xFFE85B78),
            size: 19,
          ),
        ],
      ),
    );
  }
}

class _EmptyFavoriteSection extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _EmptyFavoriteSection({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE9EEF5)),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF9AA8BC), size: 30),
          const SizedBox(height: 9),
          Text(
            title,
            style: GoogleFonts.poppins(
              color: const Color(0xFF25344B),
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: const Color(0xFF8995A7),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
