import 'package:flutter/material.dart';
import 'package:liquid_glass_bottom_nav/liquid_glass_bottom_nav.dart';

class CampusBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CampusBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const List<LiquidGlassNavItem> _items = [
    LiquidGlassNavItem(
      id: 'home',
      icon: Icons.home_rounded,
      label: 'Beranda',
    ),
    LiquidGlassNavItem(
      id: 'campus',
      icon: Icons.school_rounded,
      label: 'Kampus',
    ),
    LiquidGlassNavItem(
      id: 'major',
      icon: Icons.menu_book_rounded,
      label: 'Jurusan',
    ),
    LiquidGlassNavItem(
      id: 'favorite',
      icon: Icons.favorite_rounded,
      label: 'Favorit',
    ),
    LiquidGlassNavItem(
      id: 'profile',
      icon: Icons.person_rounded,
      label: 'Profil',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LiquidGlassNavBar(
      items: _items,
      selectedIndex: currentIndex,
      onTap: onTap,
      activeColor: const Color(0xFF2563EB),
      dragRainbowBorder: true,
    );
  }
}
