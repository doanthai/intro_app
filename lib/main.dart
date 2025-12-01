import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/locale_controller.dart';
import 'firebase_options.dart';
import 'l10n/gen/app_localizations.dart';
import 'pages/splash_page.dart';
import 'services/news_repository.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  FirebaseFirestore? firestore;
  Object? initError;

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firestore = FirebaseFirestore.instance;
  } catch (error, stackTrace) {
    initError = error;
    debugPrint('Firebase init failed: $error\n$stackTrace');
  }

  runApp(OrgUniformApp(firestore: firestore, initError: initError));
}

class OrgUniformApp extends StatelessWidget {
  const OrgUniformApp({super.key, required this.firestore, this.initError});

  final FirebaseFirestore? firestore;
  final Object? initError;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleController()),
        Provider(create: (_) => NewsRepository(firestore: firestore)),
      ],
      child: Consumer<LocaleController>(
        builder: (_, localeController, __) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'QK Uniform',
            theme: AppTheme.build(),
            locale: localeController.locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: const SplashPage(),
          );
        },
      ),
    );
  }
}

class BannerOverlay extends StatelessWidget {
  const BannerOverlay({
    super.key,
    required this.child,
    required this.enabled,
    required this.message,
  });

  final Widget child;
  final bool enabled;
  final String message;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    return Stack(
      children: [
        child,
        Positioned(
          left: 16,
          right: 16,
          bottom: 24,
          child: Material(
            color: Colors.redAccent,
            elevation: 8,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Firebase init issue: $message',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
