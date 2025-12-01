import 'package:cloud_firestore/cloud_firestore.dart';

class NewsArticle {
  NewsArticle({
    required this.id,
    required this.title,
    required this.summary,
    required this.imageUrl,
    required this.publishedAt,
    this.body,
    List<String>? locales,
  }) : locales = locales ?? const [];

  final String id;
  final String title;
  final String summary;
  final String? body;
  final String imageUrl;
  final DateTime publishedAt;
  final List<String> locales;

  factory NewsArticle.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    final publishedField = data['publishedAt'];
    DateTime publishedAt = DateTime.now();
    if (publishedField is Timestamp) {
      publishedAt = publishedField.toDate();
    } else if (publishedField is DateTime) {
      publishedAt = publishedField;
    } else if (publishedField is int) {
      publishedAt = DateTime.fromMillisecondsSinceEpoch(publishedField);
    }

    final localesField = data['locales'];
    final locale = data['locale'];
    final List<String> parsedLocales = [
      if (locale is String && locale.isNotEmpty) locale,
      if (localesField is Iterable)
        ...localesField
            .whereType<String>()
            .map((value) => value.trim())
            .where((value) => value.isNotEmpty),
    ];

    return NewsArticle(
      id: doc.id,
      title: (data['title'] ?? '') as String,
      summary: (data['summary'] ?? data['body'] ?? '') as String,
      body: (data['body'] as String?)?.trim(),
      imageUrl: (data['imageUrl'] ?? '') as String,
      publishedAt: publishedAt,
      locales: parsedLocales,
    );
  }

  bool supportsLocale(String localeCode) {
    if (locales.isEmpty) return true;
    return locales.contains(localeCode) || locales.contains('all');
  }
}

