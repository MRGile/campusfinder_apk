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
  late TabController _tabController;
  bool _isFavorite = false;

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

  @override
  Widget build(BuildContext context) {
    final campus = widget.campus;
    // Derive initials from shortName or first 2 chars of name
    final initials = campus.shortName.isNotEmpty
        ? campus.shortName.substring(0, campus.shortName.length.clamp(0, 3))
        : campus.name.substring(0, campus.name.length.clamp(0, 2));

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ── Hero Image + floating buttons ──────────────────────────────
          Stack(
            children: [
              // Hero image
              SizedBox(
                width: double.infinity,
                height: 220,
                child: Image.network(
                  campus.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    color: AppColors.primaryDark,
                    child: const Icon(Icons.image_not_supported,
                        color: Colors.white54, size: 48),
                  ),
                ),
              ),
              // Back button — top-left
              Positioned(
                top: MediaQuery.of(context).padding.top + 8,
                left: 16,
                child: _CircleIconButton(
                  icon: Icons.arrow_back_ios_new_rounded,
                  onTap: () => Navigator.pop(context),
                ),
              ),
              // Heart button — top-right
              Positioned(
                top: MediaQuery.of(context).padding.top + 8,
                right: 16,
                child: _CircleIconButton(
                  icon: _isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  iconColor:
                      _isFavorite ? AppColors.red : AppColors.ink,
                  onTap: () => setState(() => _isFavorite = !_isFavorite),
                ),
              ),
            ],
          ),

          // ── Info card (overlapping image slightly via negative margin) ──
          Transform.translate(
            offset: const Offset(0, -16),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Campus logo avatar
                  Container(
                    width: 56,
                    height: 56,
                    decoration: const BoxDecoration(
                      color: AppColors.amber,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        initials,
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Name + badge + location
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                campus.name,
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ink,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 6),
                            // PTN / PTS badge
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 7, vertical: 2),
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: AppColors.primary, width: 1.2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                campus.type,
                                style: GoogleFonts.poppins(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.location_on_rounded,
                                size: 13, color: AppColors.muted),
                            const SizedBox(width: 3),
                            Text(
                              campus.location,
                              style: GoogleFonts.poppins(
                                  fontSize: 12, color: AppColors.muted),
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

          // ── Tab Bar ───────────────────────────────────────────────────
          Transform.translate(
            offset: const Offset(0, -16),
            child: Container(
              color: Colors.white,
              child: TabBar(
                controller: _tabController,
                indicatorColor: AppColors.primary,
                indicatorWeight: 2.5,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.muted,
                labelStyle: GoogleFonts.poppins(
                    fontSize: 13, fontWeight: FontWeight.w600),
                unselectedLabelStyle:
                    GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w400),
                tabs: const [
                  Tab(text: 'Tentang'),
                  Tab(text: 'Program Studi'),
                  Tab(text: 'Informasi'),
                ],
              ),
            ),
          ),

          // ── Tab content ───────────────────────────────────────────────
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -16),
              child: TabBarView(
                controller: _tabController,
                children: [
                  _TentangTab(campus: campus),
                  _JurusanTab(campus: campus),
                  _FasilitasTab(campus: campus),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Floating circle icon button ───────────────────────────────────────────────
class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final Color? iconColor;
  final VoidCallback onTap;
  const _CircleIconButton({
    required this.icon,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          size: 18,
          color: iconColor ?? AppColors.ink,
        ),
      ),
    );
  }
}

// ── Tentang Tab ───────────────────────────────────────────────────────────────
class _TentangTab extends StatelessWidget {
  final CampusModel campus;
  const _TentangTab({required this.campus});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section title
          Text(
            'Tentang Universitas',
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 8),
          // Description
          Text(
            campus.description,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: AppColors.muted,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 20),
          // Website card row
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.line),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.language_rounded,
                    size: 20, color: AppColors.muted),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Website Resmi',
                        style: GoogleFonts.poppins(
                            fontSize: 11, color: AppColors.muted),
                      ),
                      Text(
                        campus.website,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.primary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.open_in_new_rounded,
                    size: 16, color: AppColors.primary),
              ],
            ),
          ),
          const SizedBox(height: 28),
          // Simpan ke Favorit button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.bookmark_border_rounded,
                  color: Colors.white, size: 20),
              label: Text(
                'Simpan ke Favorit',
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.ink,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Jurusan Tab (Program Studi) ───────────────────────────────────────────────
class _JurusanTab extends StatelessWidget {
  final CampusModel campus;
  const _JurusanTab({required this.campus});

  @override
  Widget build(BuildContext context) {
    // Individual dummy major variables — no arrays
    final majorName1 = 'Teknik Informatika';
    final majorFaculty1 = 'Fakulitas Ilmu Komputer';
    final majorQuota1 = 120;
    final majorAccred1 = 'A';

    final majorName2 = 'Sistem Informasi';
    final majorFaculty2 = 'Fakultas Ilmu Komputer';
    final majorQuota2 = 90;
    final majorAccred2 = 'A';

    final majorName3 = 'Kedokteran';
    final majorFaculty3 = 'Fakultas Kedokteran';
    final majorQuota3 = 60;
    final majorAccred3 = 'A';

    final majorName4 = 'Hukum';
    final majorFaculty4 = 'Fakultas Hukum';
    final majorQuota4 = 100;
    final majorAccred4 = 'A';

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Program Studi Tersedia',
              style: AppTextStyles.heading3.copyWith(fontSize: 15)),
          const SizedBox(height: 4),
          Text('${campus.totalPrograms} program studi aktif',
              style: AppTextStyles.body2),
          const SizedBox(height: 16),
          _MajorItem(
              name: majorName1,
              faculty: majorFaculty1,
              quota: majorQuota1,
              accred: majorAccred1,
              emoji: '💻'),
          const SizedBox(height: 10),
          _MajorItem(
              name: majorName2,
              faculty: majorFaculty2,
              quota: majorQuota2,
              accred: majorAccred2,
              emoji: '📊'),
          const SizedBox(height: 10),
          _MajorItem(
              name: majorName3,
              faculty: majorFaculty3,
              quota: majorQuota3,
              accred: majorAccred3,
              emoji: '🏥'),
          const SizedBox(height: 10),
          _MajorItem(
              name: majorName4,
              faculty: majorFaculty4,
              quota: majorQuota4,
              accred: majorAccred4,
              emoji: '⚖️'),
          const SizedBox(height: 100),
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
  final String emoji;
  const _MajorItem(
      {required this.name,
      required this.faculty,
      required this.quota,
      required this.accred,
      required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2))
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12)),
            child: Center(child: Text(emoji, style: const TextStyle(fontSize: 22))),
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
                Text(faculty,
                    style: GoogleFonts.poppins(
                        fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(height: 4),
                Row(children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                        color: AppColors.green.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4)),
                    child: Text('Akred $accred',
                        style: TextStyle(
                            color: AppColors.green,
                            fontSize: 10,
                            fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(width: 8),
                  Text('Kuota: $quota',
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: AppColors.textSecondary)),
                ]),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textLight),
        ],
      ),
    );
  }
}

// ── Fasilitas Tab (Informasi) ─────────────────────────────────────────────────
class _FasilitasTab extends StatelessWidget {
  final CampusModel campus;
  const _FasilitasTab({required this.campus});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Fasilitas Kampus',
              style: AppTextStyles.heading3.copyWith(fontSize: 15)),
          const SizedBox(height: 4),
          Text('Fasilitas lengkap untuk mendukung kegiatan akademik',
              style: AppTextStyles.body2),
          const SizedBox(height: 16),
          // Fasilitas grid — no arrays, 6 individual items
          Row(
            children: [
              Expanded(
                  child: _FasilitasCard(
                      icon: Icons.local_library_rounded,
                      label: 'Perpustakaan',
                      desc: 'Koleksi 500k+ buku')),
              const SizedBox(width: 12),
              Expanded(
                  child: _FasilitasCard(
                      icon: Icons.science_rounded,
                      label: 'Laboratorium',
                      desc: '80+ lab modern')),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                  child: _FasilitasCard(
                      icon: Icons.sports_soccer_rounded,
                      label: 'Olahraga',
                      desc: 'Lapangan & GOR')),
              const SizedBox(width: 12),
              Expanded(
                  child: _FasilitasCard(
                      icon: Icons.hotel_rounded,
                      label: 'Asrama',
                      desc: 'Kapasitas 5000')),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                  child: _FasilitasCard(
                      icon: Icons.wifi_rounded,
                      label: 'Internet',
                      desc: 'WiFi seluruh area')),
              const SizedBox(width: 12),
              Expanded(
                  child: _FasilitasCard(
                      icon: Icons.local_hospital_rounded,
                      label: 'Klinik',
                      desc: '24 jam tersedia')),
            ],
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _FasilitasCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String desc;
  const _FasilitasCard(
      {required this.icon, required this.label, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 6,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary, size: 22),
          ),
          const SizedBox(height: 10),
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark)),
          Text(desc,
              style: GoogleFonts.poppins(
                  fontSize: 11, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
