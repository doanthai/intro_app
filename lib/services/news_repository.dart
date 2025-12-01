import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../models/news_article.dart';

enum NewsErrorType { notConfigured, unknown }

class NewsDataException implements Exception {
  const NewsDataException(this.type, {this.reason, this.stackTrace});

  final NewsErrorType type;
  final Object? reason;
  final StackTrace? stackTrace;

  @override
  String toString() => 'NewsDataException(type: $type, reason: $reason)';
}

class NewsRepository {
  const NewsRepository({FirebaseFirestore? firestore}) : _firestore = firestore;

  final FirebaseFirestore? _firestore;

  bool get isConfigured => _firestore != null;

  FirebaseFirestore? get firestore => _firestore;

  Stream<List<NewsArticle>> watchNews(Locale locale) {
    final firestore = _firestore;
    if (firestore == null) {
      return Stream<List<NewsArticle>>.error(
        const NewsDataException(NewsErrorType.notConfigured),
      );
    }

    final language = locale.languageCode;
    final collection = firestore
        .collection('news')
        .orderBy('publishedAt', descending: true)
        .limit(12);

    return collection.snapshots().transform(
      StreamTransformer<QuerySnapshot<Map<String, dynamic>>,
          List<NewsArticle>>.fromHandlers(
        handleData: (snapshot, sink) {
          final articles = snapshot.docs
              .map(NewsArticle.fromDoc)
              .where((article) => article.supportsLocale(language))
              .toList();
          sink.add(articles);
        },
        handleError: (error, stackTrace, sink) {
          sink.addError(
            NewsDataException(
              NewsErrorType.unknown,
              reason: error,
              stackTrace: stackTrace,
            ),
          );
        },
      ),
    );
  }
}

