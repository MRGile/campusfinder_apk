import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/models/campus_model.dart';
import '../../../shared/widgets/campus_card.dart';
import '../../campus/screens/campus_detail_screen.dart';
import '../widgets/favorite_item.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});
  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  bool _fav1 = true;
  bool _fav2 = true;

  void _goToDetail(CampusModel campus) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => CampusDetailScreen(campus: campus)));
  }

  @override
  Widget build(BuildContext context) {
    // Suppress unused import warning
    const FavoriteItem();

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
        description: 'Universitas Indonesia adalah perguruan tinggi negeri tertua di Indonesia.',
        isFavorite: _fav1);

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
        description: 'Universitas Gadjah Mada adalah universitas negeri penelitian di Yogyakarta.',
        isFavorite: _fav2);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: AppColors.primary,
            expandedHeight: 100,
            flexibleSpace: FlexibleSpaceBar(
              title: Text('Kampus Favorit',
                  style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 18)),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                      colors: [Color(0xFF1A56DB), Color(0xFF2563EB)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('TERSIMPAN', style: AppTextStyles.sectionLabel),
                  const SizedBox(height: 4),
                  Text('Kampus yang kamu simpan', style: AppTextStyles.sectionTitle),
                  const SizedBox(height: 4),
                  Text('2 kampus favorit', style: AppTextStyles.body2),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Row(
                children: [
                  CampusCard(
                    campus: favCampus1,
                    onTap: () => _goToDetail(favCampus1),
                    onFavorite: () => setState(() => _fav1 = !_fav1),
                  ),
                  const SizedBox(width: 16),
                  CampusCard(
                    campus: favCampus2,
                    onTap: () => _goToDetail(favCampus2),
                    onFavorite: () => setState(() => _fav2 = !_fav2),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('JURUSAN TERSIMPAN', style: AppTextStyles.sectionLabel),
                  const SizedBox(height: 4),
                  Text('Jurusan yang kamu minati', style: AppTextStyles.sectionTitle),
                ],
              ),
            ),
          ),
          // Favorite jurusan items — individual, no array
          SliverToBoxAdapter(
            child: _FavMajorItem(
                emoji: '💻',
                name: 'Teknik Informatika',
                campus: 'Universitas Indonesia',
                category: 'Teknologi'),
          ),
          SliverToBoxAdapter(
            child: _FavMajorItem(
                emoji: '🏥',
                name: 'Kedokteran',
                campus: 'Universitas Gadjah Mada',
                category: 'Kesehatan'),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

class _FavMajorItem extends StatelessWidget {
  final String emoji;
  final String name;
  final String campus;
  final String category;

  const _FavMajorItem(
      {required this.emoji,
      required this.name,
      required this.campus,
      required this.category});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12)),
            child: Center(child: Text(emoji, style: const TextStyle(fontSize: 24))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textDark)),
                Text(campus,
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(4)),
                  child: Text(category,
                      style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          const Icon(Icons.favorite_rounded, color: AppColors.red, size: 20),
        ],
      ),
    );
  }
}
