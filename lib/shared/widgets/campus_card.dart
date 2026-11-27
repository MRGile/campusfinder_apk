import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../models/campus_model.dart';

class CampusCard extends StatefulWidget {
  const CampusCard({
    super.key,
    this.campus,
    this.onTap,
    this.onFavorite,
    this.name,
    this.city,
    this.code,
    this.programs,
    this.imageUrl,
    this.tone = const Color(0xFFE7F1EC),
    this.cardWidth = 278,
  });

  final CampusModel? campus;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;
  final String? name;
  final String? city;
  final String? code;
  final String? programs;
  final String? imageUrl;
  final Color tone;
  final double cardWidth;

  String get _name => campus?.name ?? name ?? 'Kampus';
  String get _city => campus?.location ?? city ?? '';
  String get _code => campus?.shortName ?? code ?? 'K';
  String get _programs => campus == null ? (programs ?? '') : '${campus!.totalPrograms} program studi';
  String? get _imageUrl => campus?.imageUrl ?? imageUrl;

  @override
  State<CampusCard> createState() => _CampusCardState();
}

class _CampusCardState extends State<CampusCard> {
  bool _isFavorite = false;

  bool get _favorite => widget.campus?.isFavorite ?? _isFavorite;

  void _toggleFavorite() {
    if (widget.onFavorite != null) {
      widget.onFavorite!();
    } else {
      setState(() => _isFavorite = !_isFavorite);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.cardWidth,
      child: Material(
        color: AppColors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.line),
        ),
        child: InkWell(
          onTap: widget.onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 134,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (widget._imageUrl case final imageUrl?)
                      Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => _CampusArtwork(code: widget._code, tone: widget.tone),
                      )
                    else
                      _CampusArtwork(code: widget._code, tone: widget.tone),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x16000000), Color(0x20000000)],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 13,
                      top: 13,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(8)),
                        child: Text(widget.campus?.type ?? 'PTN', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 0.8, color: AppColors.ink)),
                      ),
                    ),
                    Positioned(
                      right: 11,
                      top: 10,
                      child: Material(
                        color: Colors.white.withValues(alpha: 0.92),
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: _toggleFavorite,
                          child: SizedBox(
                            width: 36,
                            height: 36,
                            child: Icon(_favorite ? Icons.favorite_rounded : Icons.favorite_border_rounded, size: 18, color: _favorite ? AppColors.red : AppColors.ink),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 13, 15, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget._name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.ink)),
                    const SizedBox(height: 7),
                    Row(children: [const Icon(Icons.location_on_outlined, size: 15, color: AppColors.muted), const SizedBox(width: 3), Expanded(child: Text(widget._city, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, color: AppColors.muted)))]),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.menu_book_outlined, size: 15, color: AppColors.primary),
                        const SizedBox(width: 5),
                        Expanded(child: Text(widget._programs, style: const TextStyle(fontSize: 11, color: AppColors.muted))),
                        TextButton(
                          onPressed: widget.onTap ?? () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Detail ${widget._name}'))),
                          style: TextButton.styleFrom(foregroundColor: AppColors.primary, padding: const EdgeInsets.symmetric(horizontal: 5), minimumSize: const Size(45, 32)),
                          child: const Text('Detail', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 11)),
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

class _CampusArtwork extends StatelessWidget {
  const _CampusArtwork({required this.code, required this.tone});

  final String code;
  final Color tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: tone,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(left: -12, bottom: -42, child: _circle(124, Colors.white.withValues(alpha: 0.3))),
          Positioned(right: -31, top: -55, child: _circle(150, AppColors.primary.withValues(alpha: 0.1))),
          Container(
            width: 74,
            height: 74,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(23)),
            child: Text(code, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, letterSpacing: -0.6, color: AppColors.primaryDark)),
          ),
        ],
      ),
    );
  }

  Widget _circle(double size, Color color) => Container(width: size, height: size, decoration: BoxDecoration(color: color, shape: BoxShape.circle));
}
