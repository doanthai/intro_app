import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../l10n/gen/app_localizations.dart';
import '../models/news_article.dart';
import '../services/news_repository.dart';
import '../theme/app_theme.dart';
import '../utils/layout_utils.dart';
import '../widgets/section_header.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  int _requestSeed = 0;

  void _retry() {
    setState(() => _requestSeed++);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final repo = context.watch<NewsRepository>();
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
              SectionHeader(title: l10n.newsTitle, subtitle: l10n.newsSubtitle),
              const SizedBox(height: 24),
              StreamBuilder<List<NewsArticle>>(
                key: ValueKey(_requestSeed),
                stream: repo.watchNews(Localizations.localeOf(context)),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const _NewsLoadingState();
                  }

                  if (snapshot.hasError) {
                    final error = snapshot.error;
                    final isConfigError =
                        error is NewsDataException &&
                        error.type == NewsErrorType.notConfigured;
                    final message = isConfigError
                        ? l10n.newsConfigMissing
                        : l10n.newsError;
                    return _NewsErrorState(
                      message: message,
                      actionLabel: l10n.newsRetry,
                      onAction: _retry,
                    );
                  }

                  final articles = snapshot.data ?? [];
                  if (articles.isEmpty) {
                    return _NewsEmptyState(message: l10n.newsEmpty);
                  }

                  return Column(
                    children: [
                      for (final article in articles) ...[
                        _NewsCard(article: article),
                        const SizedBox(height: 24),
                      ],
                    ],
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

class _NewsCard extends StatelessWidget {
  const _NewsCard({required this.article});

  final NewsArticle article;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dateFormat = DateFormat.yMMMMd(l10n.localeName);
    final theme = Theme.of(context);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: article.imageUrl.isEmpty
                ? Image.asset('assets/images/hero.png', fit: BoxFit.cover)
                : FadeInImage.assetNetwork(
                    placeholder: 'assets/images/hero.png',
                    image: article.imageUrl,
                    fit: BoxFit.cover,
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 12,
                  children: [
                    Chip(
                      label: Text(
                        dateFormat.format(article.publishedAt),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      backgroundColor: BrandColors.gold.withOpacity(0.2),
                    ),
                    Text(
                      '#${article.id}',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.outline,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  article.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: BrandColors.deepNavy,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  article.summary,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                ),
                if (article.body != null && article.body!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    article.body!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      height: 1.5,
                      color: theme.colorScheme.onSurface.withOpacity(0.85),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NewsLoadingState extends StatelessWidget {
  const _NewsLoadingState();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        _SkeletonCard(),
        const SizedBox(height: 16),
        Text(l10n.newsLoading, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          Container(height: 160, color: Colors.grey.shade200),
          Container(
            height: 120,
            width: double.infinity,
            color: Colors.grey.shade100,
          ),
        ],
      ),
    );
  }
}

class _NewsErrorState extends StatelessWidget {
  const _NewsErrorState({
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: BrandColors.flame.withOpacity(0.08),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(message, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: onAction, child: Text(actionLabel)),
        ],
      ),
    );
  }
}

class _NewsEmptyState extends StatelessWidget {
  const _NewsEmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Text(message, style: Theme.of(context).textTheme.bodyLarge),
    );
  }
}
