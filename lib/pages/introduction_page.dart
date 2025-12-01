import 'package:flutter/material.dart';
import '../l10n/gen/app_localizations.dart';
import '../theme/app_theme.dart';
import '../utils/layout_utils.dart';

class IntroductionPage extends StatelessWidget {
  const IntroductionPage({super.key, required this.onQuoteTap});

  final VoidCallback onQuoteTap;

  @override
  Widget build(BuildContext context) {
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
              _HeroSection(onQuoteTap: onQuoteTap),
              const SizedBox(height: 32),
              const _MissionSection(),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.onQuoteTap});

  final VoidCallback onQuoteTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 900;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isWide ? 48 : 24,
        vertical: isWide ? 48 : 32,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [BrandColors.flame.withOpacity(0.95), BrandColors.deepNavy],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(40),
        image: DecorationImage(
          image: const AssetImage('assets/images/hero.png'),
          fit: BoxFit.cover,
          opacity: isWide ? 0.3 : 0.15,
        ),
      ),
      child: Column(
        crossAxisAlignment: isWide
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Align(
            alignment: isWide ? Alignment.centerLeft : Alignment.center,
            child: Chip(
              label: Text(
                l10n.heroBadge,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              backgroundColor: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.heroTitle,
            textAlign: isWide ? TextAlign.left : TextAlign.center,
            style: theme.textTheme.displaySmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              height: 1.05,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.heroSubtitle,
            textAlign: isWide ? TextAlign.left : TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              color: Colors.white.withOpacity(0.95),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.heroDescription,
            textAlign: isWide ? TextAlign.left : TextAlign.center,
            style: theme.textTheme.titleMedium?.copyWith(
              color: Colors.white.withOpacity(0.9),
              height: 1.6,
            ),
          ),
          const SizedBox(height: 24),
          Align(
            alignment: isWide ? Alignment.centerLeft : Alignment.center,
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16,
              runSpacing: 12,
              children: [
                ElevatedButton(
                  onPressed: () {
                    onQuoteTap();
                  },
                  child: Text(l10n.heroCta.toUpperCase()),
                ),
                Text(
                  '500+ / 300+ / 98%',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          const _StatsRow(),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final stats = [
      _Stat(value: '500+', label: l10n.statsProjects),
      _Stat(value: '300+', label: l10n.statsClients),
      _Stat(value: '98%', label: l10n.statsSatisfaction),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final isRow = constraints.maxWidth > 600;
        return Wrap(
          alignment: isRow ? WrapAlignment.start : WrapAlignment.center,
          spacing: 24,
          runSpacing: 16,
          children: stats.map((stat) => _StatCard(stat: stat)).toList(),
        );
      },
    );
  }
}

class _Stat {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.stat});

  final _Stat stat;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 180,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            stat.value,
            style: theme.textTheme.displaySmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            stat.label,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: Colors.white.withOpacity(0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class _MissionSection extends StatelessWidget {
  const _MissionSection();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, BrandColors.gold.withOpacity(0.15)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.missionTitle,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: BrandColors.deepNavy,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.missionDescription,
              style: theme.textTheme.titleMedium?.copyWith(
                height: 1.5,
                color: BrandColors.deepNavy.withOpacity(0.9),
              ),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _missionHighlights(
                l10n,
              ).map((text) => _MissionChip(text)).toList(),
            ),
          ],
        ),
      ),
    );
  }

  List<String> _missionHighlights(AppLocalizations l10n) {
    final isVi = l10n.localeName.startsWith('vi');
    if (isVi) {
      return [
        'Quy trình ISO 9001:2015',
        'Mạng lưới chất liệu cao cấp',
        'Giao hàng toàn quốc đúng hẹn',
      ];
    }
    return [
      'ISO 9001:2015 workflow',
      'Premium textile sourcing',
      'Nationwide fulfillment',
    ];
  }
}

class _MissionChip extends StatelessWidget {
  const _MissionChip(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
