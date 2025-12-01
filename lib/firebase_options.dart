import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Placeholder Firebase configuration generated manually.
///
/// Replace the constant values with those from your Firebase project using
/// `flutterfire configure` or the Firebase console.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not set up for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyAfenuuosLj7dj8t0wNk1dp0H0szt-fGoA',
    appId: '1:320405653530:web:c08e3d389fc41de679e9a3',
    messagingSenderId: '320405653530',
    projectId: 'quoc-khanh-uniform',
    authDomain: 'quoc-khanh-uniform.firebaseapp.com',
    storageBucket: 'quoc-khanh-uniform.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAq3VC8pK79RnnjThyrZNUvrxZxI1RTFJw',
    appId: '1:320405653530:android:3f556a3aae03e9f379e9a3',
    messagingSenderId: '320405653530',
    projectId: 'quoc-khanh-uniform',
    storageBucket: 'quoc-khanh-uniform.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyC53ymBtGFFJBmnOrOgbClyZqGyO6tt7kU',
    appId: '1:320405653530:ios:e8e66288c38184d979e9a3',
    messagingSenderId: '320405653530',
    projectId: 'quoc-khanh-uniform',
    storageBucket: 'quoc-khanh-uniform.firebasestorage.app',
    iosBundleId: 'com.example.orgApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyC53ymBtGFFJBmnOrOgbClyZqGyO6tt7kU',
    appId: '1:320405653530:ios:e8e66288c38184d979e9a3',
    messagingSenderId: '320405653530',
    projectId: 'quoc-khanh-uniform',
    storageBucket: 'quoc-khanh-uniform.firebasestorage.app',
    iosBundleId: 'com.example.orgApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyAfenuuosLj7dj8t0wNk1dp0H0szt-fGoA',
    appId: '1:320405653530:web:58236dad360de8cc79e9a3',
    messagingSenderId: '320405653530',
    projectId: 'quoc-khanh-uniform',
    authDomain: 'quoc-khanh-uniform.firebaseapp.com',
    storageBucket: 'quoc-khanh-uniform.firebasestorage.app',
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'YOUR_FIREBASE_LINUX_API_KEY',
    appId: 'YOUR_FIREBASE_LINUX_APP_ID',
    messagingSenderId: 'YOUR_FIREBASE_SENDER_ID',
    projectId: 'YOUR_FIREBASE_PROJECT_ID',
    storageBucket: 'YOUR_FIREBASE_STORAGE_BUCKET',
  );
}
