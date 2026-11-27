import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class PopularCampus extends StatelessWidget {
  const PopularCampus({super.key, this.showInterests = true});

  final bool showInterests;

  static const List<_CampusData> _campuses = [
    _CampusData(
      name: 'Universitas Indonesia',
      city: 'Depok, Jawa Barat',
      code: 'UI',
      tone: Color(0xFFE7F1EC),
      logoColor: Color(0xFF16A34A),
    ),
    _CampusData(
      name: 'Institut Teknologi Bandung',
      city: 'Bandung, Jawa Barat',
      code: 'ITB',
      tone: Color(0xFFF5EADB),
      logoColor: Color(0xFFD97706),
    ),
    _CampusData(
      name: 'Universitas Gadjah Mada',
      city: 'Sleman, Yogyakarta',
      code: 'UGM',
      tone: Color(0xFFE8EDF4),
      logoColor: Color(0xFF2563EB),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Kampus Populer',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                  letterSpacing: -0.3,
                ),
              ),
            ),
            TextButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Daftar kampus akan ditampilkan di halaman Kampus.'),
                ),
              ),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'Lihat semua',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 13),
        SizedBox(
          height: 151,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _campuses.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              return _PopularCampusCard(campus: _campuses[index]);
            },
          ),
        ),
        if (showInterests) ...[
          const SizedBox(height: 27),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'EKSPLORASI MINAT',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(height: 7),
                    Text('Jurusan pilihan', style: AppTextStyles.section),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Daftar jurusan tersedia di halaman Jurusan.'),
                  ),
                ),
                child: const Text(
                  'Lihat semua',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 13),
          const Wrap(
            spacing: 9,
            runSpacing: 9,
            children: [
              _InterestChip(
                title: 'Informatika',
                area: 'Teknologi',
                icon: Icons.memory_rounded,
                tint: Color(0xFFEAF1F9),
              ),
              _InterestChip(
                title: 'Manajemen',
                area: 'Bisnis',
                icon: Icons.insights_rounded,
                tint: Color(0xFFFAF0E3),
              ),
              _InterestChip(
                title: 'Kedokteran',
                area: 'Kesehatan',
                icon: Icons.medical_services_outlined,
                tint: Color(0xFFEAF4EF),
              ),
              _InterestChip(
                title: 'Ilmu Komunikasi',
                area: 'Sosial',
                icon: Icons.forum_outlined,
                tint: Color(0xFFF3ECF5),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _CampusData {
  const _CampusData({
    required this.name,
    required this.city,
    required this.code,
    required this.tone,
    required this.logoColor,
  });

  final String name;
  final String city;
  final String code;
  final Color tone;
  final Color logoColor;
}

class _PopularCampusCard extends StatelessWidget {
  const _PopularCampusCard({required this.campus});

  final _CampusData campus;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 235,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color: campus.tone,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(
                  campus.code,
                  style: TextStyle(
                    color: campus.logoColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.north_east_rounded,
                size: 17,
                color: AppColors.muted,
              ),
            ],
          ),
          const Spacer(),
          Text(
            campus.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              height: 1.25,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              const Icon(
                Icons.location_on_outlined,
                size: 13,
                color: AppColors.muted,
              ),
              const SizedBox(width: 3),
              Expanded(
                child: Text(
                  campus.city,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.muted,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InterestChip extends StatelessWidget {
  const _InterestChip({
    required this.title,
    required this.area,
    required this.icon,
    required this.tint,
  });

  final String title;
  final String area;
  final IconData icon;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('$title, bidang $area dipilih.')),
      ),
      child: Container(
        constraints: const BoxConstraints(minWidth: 145),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: tint,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.ink, size: 19),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  area,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
