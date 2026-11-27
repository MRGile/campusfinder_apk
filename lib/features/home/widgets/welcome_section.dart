import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class WelcomeSection extends StatelessWidget {
  const WelcomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          decoration: BoxDecoration(
            color:AppColors.mint.withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.explore_rounded, size: 14, color: AppColors.primary),
              SizedBox(width: 6),
              Text(
                'TEMUKAN MASA DEPANMU',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          'Kenali Jurusannya,\\nTemukan Kampusnya.',
          style: TextStyle(
            fontSize: 28,
            height: 1.18,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.8,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 9),
        const Text(
          'Jelajahi pilihan kampus dan jurusan untuk\\nmerencanakan langkah berikutnya.',
          style: TextStyle(
            fontSize: 13,
            height: 1.55,
            color: AppColors.muted,
          ),
        ),
      ],
    );
  }
}
