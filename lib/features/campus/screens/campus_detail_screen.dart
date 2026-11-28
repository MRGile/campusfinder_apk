import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/models/campus_model.dart';

class CampusDetailScreen extends StatefulWidget {
  final CampusModel campus;

  const CampusDetailScreen({super.key, required this.campus});

  @override
  State<CampusDetailScreen> createState() => _CampusDetailScreenState();
}

class _CampusDetailScreenState extends State<CampusDetailScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.campus.isFavorite;
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _toggleFavorite() {
    setState(() => _isFavorite = !_isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    final campus = widget.campus;
    final initials = campus.shortName.isNotEmpty
        ? campus.shortName.substring(
            0, campus.shortName.length.clamp(0, 3).toInt())
        : campus.name.substring(0, campus.name.length.clamp(0, 2).toInt());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            _CampusHero(
              imageUrl: campus.imageUrl,
              isFavorite: _isFavorite,
              onBack: () => Navigator.pop(context),
              onFavorite: _toggleFavorite,
            ),
            Transform.translate(
              offset: const Offset(0, -22),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: _CampusHeaderCard(
                  campus: campus,
                  initials: initials,
                ),
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -12),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 18),
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.line),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  labelColor: AppColors.white,
                  unselectedLabelColor: AppColors.muted,
                  labelStyle: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                  unselectedLabelStyle: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                  tabs: const [
                    Tab(text: 'Tentang'),
                    Tab(text: 'Program Studi'),
                    Tab(text: 'Informasi'),
                  ],
                ),
              ),
            ),
            Expanded(
              child: Transform.translate(
                offset: const Offset(0, -5),
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _TentangTab(
                      campus: campus,
                      isFavorite: _isFavorite,
                      onFavorite: _toggleFavorite,
                    ),
                    _JurusanTab(campus: campus),
                    _FasilitasTab(campus: campus),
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

class _CampusHero extends StatelessWidget {
  final String imageUrl;
  final bool isFavorite;
  final VoidCallback onBack;
  final VoidCallback onFavorite;

  const _CampusHero({
    required this.imageUrl,
    required this.isFavorite,
    required this.onBack,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: 238,
          width: double.infinity,
          child: Image.network(
            imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              color: AppColors.primaryDark,
              child: const Icon(
                Icons.account_balance_rounded,
                color: Colors.white70,
                size: 58,
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.35),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.18),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).padding.top + 10,
          left: 18,
          child: _RoundActionButton(
            icon: Icons.arrow_back_rounded,
            onTap: onBack,
          ),
        ),
        Positioned(
          top: MediaQuery.of(context).padding.top + 10,
          right: 18,
          child: _RoundActionButton(
            icon: isFavorite
                ? Icons.favorite_rounded
                : Icons.favorite_border_rounded,
            iconColor: isFavorite ? AppColors.red : AppColors.ink,
            onTap: onFavorite,
          ),
        ),
      ],
    );
  }
}

class _RoundActionButton extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final VoidCallback onTap;

  const _RoundActionButton({
    required this.icon,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(icon, size: 20, color: iconColor ?? AppColors.ink),
        ),
      ),
    );
  }
}

class _CampusHeaderCard extends StatelessWidget {
  final CampusModel campus;
  final String initials;

  const _CampusHeaderCard({required this.campus, required this.initials});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 18,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(15),
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: GoogleFonts.poppins(
                color: AppColors.primary,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 7,
                  runSpacing: 5,
                  crossAxisAlignment: WrapCrossAlignment.center,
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
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                Text(
                  campus.name,
                  style: GoogleFonts.poppins(
                    color: AppColors.ink,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: AppColors.muted,
                      size: 15,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        campus.location,
                        style: GoogleFonts.poppins(
                          color: AppColors.muted,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TentangTab extends StatelessWidget {
  final CampusModel campus;
  final bool isFavorite;
  final VoidCallback onFavorite;

  const _TentangTab({
    required this.campus,
    required this.isFavorite,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeading(
            title: 'Tentang Universitas',
            subtitle: 'Kenali lebih dekat kampus pilihanmu',
          ),
          const SizedBox(height: 14),
          Text(
            campus.description,
            style: GoogleFonts.poppins(
              color: AppColors.muted,
              fontSize: 12,
              height: 1.8,
            ),
          ),
          const SizedBox(height: 20),
          _InfoRowCard(
            icon: Icons.language_rounded,
            title: 'Website Resmi',
            value: campus.website,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onFavorite,
              icon: Icon(
                isFavorite
                    ? Icons.bookmark_added_rounded
                    : Icons.bookmark_add_outlined,
                size: 19,
              ),
              label: Text(
                isFavorite ? 'Tersimpan di Favorit' : 'Simpan ke Favorit',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _JurusanTab extends StatelessWidget {
  final CampusModel campus;
  const _JurusanTab({required this.campus});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionHeading(
            title: 'Program Studi Tersedia',
            subtitle: '${campus.totalPrograms} program studi aktif',
          ),
          const SizedBox(height: 15),
          const _MajorItem(
            name: 'Teknik Informatika',
            faculty: 'Fakultas Ilmu Komputer',
            quota: 120,
            accred: 'A',
            icon: Icons.code_rounded,
          ),
          const SizedBox(height: 10),
          const _MajorItem(
            name: 'Sistem Informasi',
            faculty: 'Fakultas Ilmu Komputer',
            quota: 90,
            accred: 'A',
            icon: Icons.analytics_outlined,
          ),
          const SizedBox(height: 10),
          const _MajorItem(
            name: 'Kedokteran',
            faculty: 'Fakultas Kedokteran',
            quota: 60,
            accred: 'A',
            icon: Icons.medical_services_outlined,
          ),
          const SizedBox(height: 10),
          const _MajorItem(
            name: 'Hukum',
            faculty: 'Fakultas Hukum',
            quota: 100,
            accred: 'A',
            icon: Icons.gavel_rounded,
          ),
        ],
      ),
    );
  }
}

class _MajorItem extends StatelessWidget {
  final String name;
  final String faculty;
  final int quota;
  final String accred;
  final IconData icon;

  const _MajorItem({
    required this.name,
    required this.faculty,
    required this.quota,
    required this.accred,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.primary, size: 21),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.poppins(
                    color: AppColors.ink,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  faculty,
                  style: GoogleFonts.poppins(
                    color: AppColors.muted,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 7),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    _SmallTag(
                      icon: Icons.verified_outlined,
                      text: 'Akreditasi $accred',
                      color: AppColors.green,
                    ),
                    _SmallTag(
                      icon: Icons.people_outline_rounded,
                      text: 'Kuota $quota',
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.muted,
            size: 20,
          ),
        ],
      ),
    );
  }
}

class _FasilitasTab extends StatelessWidget {
  final CampusModel campus;
  const _FasilitasTab({required this.campus});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionHeading(
            title: 'Fasilitas Kampus',
            subtitle: 'Fasilitas untuk mendukung kegiatan akademik',
          ),
          const SizedBox(height: 15),
          Row(
            children: const [
              Expanded(
                child: _FasilitasCard(
                  icon: Icons.local_library_outlined,
                  label: 'Perpustakaan',
                  desc: 'Koleksi 500k+ buku',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _FasilitasCard(
                  icon: Icons.science_outlined,
                  label: 'Laboratorium',
                  desc: '80+ lab modern',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: const [
              Expanded(
                child: _FasilitasCard(
                  icon: Icons.sports_soccer_outlined,
                  label: 'Olahraga',
                  desc: 'Lapangan & GOR',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _FasilitasCard(
                  icon: Icons.hotel_outlined,
                  label: 'Asrama',
                  desc: 'Kapasitas 5000',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: const [
              Expanded(
                child: _FasilitasCard(
                  icon: Icons.wifi_rounded,
                  label: 'Internet',
                  desc: 'WiFi seluruh area',
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _FasilitasCard(
                  icon: Icons.local_hospital_outlined,
                  label: 'Klinik',
                  desc: '24 jam tersedia',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FasilitasCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String desc;

  const _FasilitasCard({
    required this.icon,
    required this.label,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 132),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: GoogleFonts.poppins(
              color: AppColors.ink,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            desc,
            style: GoogleFonts.poppins(
              color: AppColors.muted,
              fontSize: 9,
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

  const _SectionHeading({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.heading3.copyWith(
            color: AppColors.ink,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: GoogleFonts.poppins(
            color: AppColors.muted,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

class _InfoRowCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoRowCard({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.09),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: AppColors.muted,
                    fontSize: 10,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    color: AppColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.open_in_new_rounded,
              color: AppColors.primary, size: 17),
        ],
      ),
    );
  }
}

class _SmallTag extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _SmallTag({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: color),
          const SizedBox(width: 3),
          Text(
            text,
            style: GoogleFonts.poppins(
              color: color,
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
