import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/models/major_model.dart';
import '../widgets/major_list_item.dart';

class MajorScreen extends StatefulWidget {
  const MajorScreen({super.key});

  @override
  State<MajorScreen> createState() => _MajorScreenState();
}

class _MajorScreenState extends State<MajorScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _selectedCategory = 'Semua';
  String _searchQuery = '';

  static const List<String> _categories = [
    'Semua',
    'Teknologi',
    'Sains',
    'Sosial',
    'Bisnis',
    'Kesehatan',
  ];

  late final List<MajorModel> _allMajors = [
    MajorModel(
      id: 'm1',
      name: 'Informatika',
      faculty: 'Fakultas Ilmu Komputer',
      campus: 'Universitas Indonesia',
      campusShortName: 'UI',
      description:
          'Mempelajari ilmu komputer, algoritma, pemrograman, dan pengembangan perangkat lunak.',
      quota: 120,
      accreditation: 'A',
      rating: 4.9,
      category: 'Teknologi',
      iconEmoji: '💻',
    ),
    MajorModel(
      id: 'm2',
      name: 'Sistem Informasi',
      faculty: 'Fakultas Ilmu Komputer',
      campus: 'Universitas Gadjah Mada',
      campusShortName: 'UGM',
      description:
          'Mempelajari sistem informasi, basis data, dan manajemen teknologi informasi.',
      quota: 100,
      accreditation: 'A',
      rating: 4.7,
      category: 'Teknologi',
      iconEmoji: '🖥️',
    ),
    MajorModel(
      id: 'm3',
      name: 'Teknik Elektro',
      faculty: 'Fakultas Teknik',
      campus: 'Institut Teknologi Bandung',
      campusShortName: 'ITB',
      description:
          'Mempelajari rangkaian listrik, elektronika, dan sistem tenaga elektrik.',
      quota: 90,
      accreditation: 'A',
      rating: 4.8,
      category: 'Teknologi',
      iconEmoji: '⚡',
    ),
    MajorModel(
      id: 'm4',
      name: 'Kedokteran',
      faculty: 'Fakultas Kedokteran',
      campus: 'Universitas Indonesia',
      campusShortName: 'UI',
      description:
          'Mempelajari ilmu kedokteran, kesehatan manusia, dan praktik medis klinis.',
      quota: 60,
      accreditation: 'A',
      rating: 4.9,
      category: 'Kesehatan',
      iconEmoji: '🏥',
    ),
    MajorModel(
      id: 'm5',
      name: 'Ilmu Komunikasi',
      faculty: 'Fakultas Ilmu Sosial',
      campus: 'Universitas Gadjah Mada',
      campusShortName: 'UGM',
      description:
          'Mempelajari komunikasi massa, hubungan masyarakat, dan media digital.',
      quota: 100,
      accreditation: 'A',
      rating: 4.6,
      category: 'Sosial',
      iconEmoji: '📢',
    ),
    MajorModel(
      id: 'm6',
      name: 'Manajemen Bisnis',
      faculty: 'Fakultas Ekonomi & Bisnis',
      campus: 'Universitas Indonesia',
      campusShortName: 'UI',
      description:
          'Mempelajari strategi bisnis, manajemen organisasi, dan kepemimpinan perusahaan.',
      quota: 150,
      accreditation: 'A',
      rating: 4.7,
      category: 'Bisnis',
      iconEmoji: '📊',
    ),
  ];

  List<MajorModel> get _filteredMajors {
    final query = _searchQuery.trim().toLowerCase();

    return _allMajors.where((major) {
      final matchesCategory = _selectedCategory == 'Semua' ||
          major.category == _selectedCategory;

      final matchesSearch = query.isEmpty ||
          major.name.toLowerCase().contains(query) ||
          major.faculty.toLowerCase().contains(query) ||
          major.campus.toLowerCase().contains(query) ||
          major.campusShortName.toLowerCase().contains(query);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredMajors;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      body: SafeArea(
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.10),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            Icons.school_rounded,
                            color: AppColors.primary,
                            size: 22,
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
                                  color: Color(0xFF172B4D),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.3,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                'Temukan pilihan studimu',
                                style: TextStyle(
                                  color: Color(0xFF8793A7),
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: const Color(0xFFE9EEF5)),
                          ),
                          child: Icon(
                            Icons.notifications_none_rounded,
                            color: const Color(0xFF53627A),
                            size: 21,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Jelajahi Jurusan',
                      style: TextStyle(
                        color: Color(0xFF172B4D),
                        fontSize: 25,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.8,
                      ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      'Temukan jurusan yang sesuai dengan minat dan tujuanmu.',
                      style: TextStyle(
                        color: Color(0xFF7B8799),
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE8EDF4)),
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: (value) {
                          setState(() => _searchQuery = value);
                        },
                        textInputAction: TextInputAction.search,
                        decoration: InputDecoration(
                          hintText: 'Cari jurusan, kampus, atau fakultas...',
                          hintStyle: const TextStyle(
                            color: Color(0xFFA0AABC),
                            fontSize: 12,
                          ),
                          prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: Color(0xFF8C9AAF),
                            size: 21,
                          ),
                          suffixIcon: _searchQuery.isEmpty
                              ? null
                              : IconButton(
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() => _searchQuery = '');
                                  },
                                  icon: const Icon(
                                    Icons.close_rounded,
                                    size: 19,
                                    color: Color(0xFF8C9AAF),
                                  ),
                                ),
                          border: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 15),
                        ),
                      ),
                    ),
                    const SizedBox(height: 23),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Kategori Jurusan',
                            style: TextStyle(
                              color: Color(0xFF24344D),
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Text(
                          '${filtered.length} jurusan',
                          style: const TextStyle(
                            color: Color(0xFF8995A7),
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 13),
                    SizedBox(
                      height: 38,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final category = _categories[index];
                          final selected = _selectedCategory == category;

                          return _CategoryChip(
                            label: category,
                            isSelected: selected,
                            onTap: () {
                              setState(() => _selectedCategory = category);
                            },
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 23),
                    const Text(
                      'Rekomendasi Jurusan',
                      style: TextStyle(
                        color: Color(0xFF24344D),
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Pilihan jurusan dari berbagai perguruan tinggi',
                      style: TextStyle(
                        color: Color(0xFF8995A7),
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            if (filtered.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: _EmptyState(
                  onReset: () {
                    _searchController.clear();
                    setState(() {
                      _searchQuery = '';
                      _selectedCategory = 'Semua';
                    });
                  },
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: MajorListItem(major: filtered[index]),
                    ),
                    childCount: filtered.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.primary : Colors.white,
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isSelected
                  ? AppColors.primary
                  : const Color(0xFFE4EAF2),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF69778D),
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onReset;

  const _EmptyState({required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Icon(
                Icons.search_off_rounded,
                size: 30,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Jurusan tidak ditemukan',
              style: TextStyle(
                color: Color(0xFF24344D),
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 7),
            const Text(
              'Coba gunakan kata kunci atau kategori lainnya.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF8995A7),
                fontSize: 12,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 17),
            TextButton(
              onPressed: onReset,
              child: const Text('Reset pencarian'),
            ),
          ],
        ),
      ),
    );
  }
}
