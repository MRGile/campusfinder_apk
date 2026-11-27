import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_assets.dart';
import '../../../shared/models/campus_model.dart';

class ComparisonScreen extends StatelessWidget {
  const ComparisonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final campusA = CampusModel(
      id: '1',
      name: 'Universitas Indonesia',
      shortName: 'UI',
      location: 'Depok',
      type: 'PTN',
      imageUrl: AppAssets.uiImage,
      totalPrograms: 291,
      accreditationScore: 4,
      accreditation: 'A',
      rating: 4.8,
      totalStudents: 40000,
      website: 'https://www.ui.ac.id',
      description: '',
    );

    final campusB = CampusModel(
      id: '2',
      name: 'Universitas Gadjah Mada',
      shortName: 'UGM',
      location: 'Sleman',
      type: 'PTN',
      imageUrl: AppAssets.ugmImage,
      totalPrograms: 277,
      accreditationScore: 4,
      accreditation: 'A',
      rating: 4.7,
      totalStudents: 55000,
      website: 'https://www.ugm.ac.id',
      description: '',
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.ink),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Bandingkan Kampus',
          style: TextStyle(
            color: AppColors.ink,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _CampusImageRow(campusA: campusA, campusB: campusB),
            const SizedBox(height: 20),
            _ComparisonTable(campusA: campusA, campusB: campusB),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.swap_horiz_rounded, color: AppColors.white),
                label: const Text(
                  'Ganti Pilihan',
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CampusImageRow extends StatelessWidget {
  final CampusModel campusA;
  final CampusModel campusB;

  const _CampusImageRow({required this.campusA, required this.campusB});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: _CampusCard(campus: campusA)),
            const SizedBox(width: 48),
            Expanded(child: _CampusCard(campus: campusB)),
          ],
        ),
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Color(0x332563EB),
                blurRadius: 8,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: const Center(
            child: Text(
              'VS',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _CampusCard extends StatelessWidget {
  final CampusModel campus;

  const _CampusCard({required this.campus});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            campus.imageUrl,
            height: 140,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) => Container(
              height: 140,
              decoration: BoxDecoration(
                color: AppColors.line,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.school, color: AppColors.muted, size: 40),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          campus.shortName,
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          campus.name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 11,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}

class _ComparisonTable extends StatelessWidget {
  final CampusModel campusA;
  final CampusModel campusB;

  const _ComparisonTable({required this.campusA, required this.campusB});

  @override
  Widget build(BuildContext context) {
    final rows = [
      _RowData(
        label: 'Lokasi',
        valueA: campusA.location,
        valueB: campusB.location,
        winnerA: null,
      ),
      _RowData(
        label: 'Status',
        valueA: campusA.type,
        valueB: campusB.type,
        winnerA: null,
      ),
      _RowData(
        label: 'Jumlah Prodi',
        valueA: '${campusA.totalPrograms}+',
        valueB: '${campusB.totalPrograms}+',
        winnerA: campusA.totalPrograms > campusB.totalPrograms
            ? true
            : campusA.totalPrograms < campusB.totalPrograms
                ? false
                : null,
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: List.generate(rows.length, (index) {
          final row = rows[index];
          final isLast = index == rows.length - 1;
          return Column(
            children: [
              _ComparisonRow(
                label: row.label,
                valueA: row.valueA,
                valueB: row.valueB,
                winnerA: row.winnerA,
              ),
              if (!isLast)
                const Divider(height: 1, thickness: 1, color: AppColors.line),
            ],
          );
        }),
      ),
    );
  }
}

class _RowData {
  final String label;
  final String valueA;
  final String valueB;
  final bool? winnerA;

  const _RowData({
    required this.label,
    required this.valueA,
    required this.valueB,
    required this.winnerA,
  });
}

class _ComparisonRow extends StatelessWidget {
  final String label;
  final String valueA;
  final String valueB;
  final bool? winnerA;

  const _ComparisonRow({
    required this.label,
    required this.valueA,
    required this.valueB,
    this.winnerA,
  });

  @override
  Widget build(BuildContext context) {
    final colorA = winnerA == true ? AppColors.primary : AppColors.ink;
    final colorB = winnerA == false ? AppColors.primary : AppColors.ink;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              valueA,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colorA,
                fontWeight: winnerA == true ? FontWeight.bold : FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
          Container(
            width: 110,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              valueB,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colorB,
                fontWeight:
                    winnerA == false ? FontWeight.bold : FontWeight.w500,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
