import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import 'controllers/locale_controller.dart';
import 'l10n/gen/app_localizations.dart';
import 'pages/contact_page.dart';
import 'pages/introduction_page.dart';
import 'pages/news_page.dart';
import 'pages/products_page.dart';
import 'services/news_repository.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const _policyUrl = 'https://uniform-quockhanh.store/policies.html';

  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeController = context.watch<LocaleController>();
    final repo = context.watch<NewsRepository>();

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          if (!repo.isConfigured)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Tooltip(
                message: l10n.newsConfigMissing,
                child: const Icon(
                  Icons.cloud_sync_outlined,
                  color: Colors.orange,
                ),
              ),
            ),
          PopupMenuButton<Locale>(
            icon: const Icon(Icons.language),
            tooltip: localeController.locale.languageCode == 'vi'
                ? 'Ngôn ngữ'
                : 'Language',
            onSelected: localeController.setLocale,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: const Locale('vi'),
                child: Text(l10n.languageVietnamese),
              ),
              PopupMenuItem(
                value: const Locale('en'),
                child: Text(l10n.languageEnglish),
              ),
            ],
          ),
          const SizedBox(width: 8),
          TextButton.icon(
            onPressed: _openPolicy,
            icon: const Icon(Icons.privacy_tip_outlined),
            label: Text(l10n.policyLabel),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 400),
        child: KeyedSubtree(key: ValueKey(_index), child: _buildPage(_index)),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        height: 72,
        onDestinationSelected: (value) {
          setState(() => _index = value);
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.navIntro,
          ),
          NavigationDestination(
            icon: const Icon(Icons.category_outlined),
            selectedIcon: const Icon(Icons.category),
            label: l10n.navProducts,
          ),
          NavigationDestination(
            icon: const Icon(Icons.newspaper_outlined),
            selectedIcon: const Icon(Icons.newspaper),
            label: l10n.navNews,
          ),
          NavigationDestination(
            icon: const Icon(Icons.support_agent_outlined),
            selectedIcon: const Icon(Icons.support_agent),
            label: l10n.navContact,
          ),
        ],
      ),
    );
  }

  Future<void> _openPolicy() async {
    final uri = Uri.parse(_policyUrl);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).policyBanner)),
        );
      }
    }
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 0:
        return IntroductionPage(
          onQuoteTap: () {
            setState(() => _index = 3);
          },
        );
      case 1:
        return const ProductsPage();
      case 2:
        return const NewsPage();
      case 3:
        return const ContactPage();
      default:
        return IntroductionPage(
          onQuoteTap: () {
            setState(() => _index = 3);
          },
        );
    }
  }
}
