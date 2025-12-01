import 'package:flutter/material.dart';

import '../l10n/gen/app_localizations.dart';
import '../theme/app_theme.dart';
import '../utils/layout_utils.dart';
import '../widgets/section_header.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final categories = _CategoryData.fromLocalization(l10n);
    final padding = responsivePadding(context, vertical: 32);
    final maxWidth = constrainedWidth(context);

    return SingleChildScrollView(
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: l10n.servicesTitle,
                subtitle: l10n.servicesSubtitle,
              ),
              const SizedBox(height: 24),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isTwoColumns = constraints.maxWidth >= 900;
                  final itemWidth = isTwoColumns
                      ? (constraints.maxWidth - 24) / 2
                      : constraints.maxWidth;
                  return Wrap(
                    spacing: 24,
                    runSpacing: 24,
                    children: categories
                        .map(
                          (category) => SizedBox(
                            width: itemWidth,
                            child: _CategoryCard(data: category),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryData {
  _CategoryData({
    required this.title,
    required this.description,
    required this.asset,
    required this.highlights,
    required this.accent,
  });

  final String title;
  final String description;
  final String asset;
  final List<String> highlights;
  final Color accent;

  static List<_CategoryData> fromLocalization(AppLocalizations l10n) {
    final isVi = l10n.localeName.startsWith('vi');
    return [
      _CategoryData(
        title: l10n.serviceCorporateTitle,
        description: l10n.serviceCorporateDescription,
        asset: 'assets/images/corporate.png',
        highlights: isVi
            ? ['Áo sơ mi chuẩn phom', 'Vest nhận diện', 'Set lễ tân']
            : ['Tailored shirts', 'Brand-forward suits', 'Reception outfits'],
        accent: BrandColors.deepNavy,
      ),
      _CategoryData(
        title: l10n.serviceSchoolTitle,
        description: l10n.serviceSchoolDescription,
        asset: 'assets/images/school.png',
        highlights: isVi
            ? ['Chất vải thoáng mát', 'Logo thêu sắc nét', 'Combo thể thao']
            : ['Cooling fabrics', 'Premium embroidery', 'PE collections'],
        accent: BrandColors.gold,
      ),
      _CategoryData(
        title: l10n.serviceProtectiveTitle,
        description: l10n.serviceProtectiveDescription,
        asset: 'assets/images/protective.png',
        highlights: isVi
            ? ['Phản quang 360°', 'Vải chống nóng', 'May gia cố đa lớp']
            : ['360° reflective trims', 'Heat resistant textiles', 'Reinforced seams'],
        accent: BrandColors.teal,
      ),
      _CategoryData(
        title: l10n.serviceHospitalityTitle,
        description: l10n.serviceHospitalityDescription,
        asset: 'assets/images/hospitality.png',
        highlights: isVi
            ? ['Phong cách boutique', 'Đồng bộ tiền sảnh', 'Phục vụ sự kiện']
            : ['Boutique-inspired', 'Lobby coordination', 'Event-ready looks'],
        accent: BrandColors.flame,
      ),
    ];
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.data});

  final _CategoryData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 6,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: SizedBox(
              height: 180,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    data.asset,
                    fit: BoxFit.cover,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.65),
                          Colors.transparent,
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 20,
                    child: Text(
                      data.title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data.description,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.4),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: data.highlights
                      .map(
                        (highlight) => Chip(
                          side: BorderSide(color: data.accent.withOpacity(0.4)),
                          labelStyle: TextStyle(
                            color: data.accent.darken(),
                            fontWeight: FontWeight.w600,
                          ),
                          label: Text(highlight),
                        ),
                      )
                      .toList(),
                )],
            ),
          ),
        ],
      ),
    );
  }
}

extension on Color {
  Color darken([double amount = .15]) {
    final hsl = HSLColor.fromColor(this);
    final adjusted = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));
    return adjusted.toColor();
  }
}

