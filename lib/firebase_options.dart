// File: lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show kIsWeb;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
class DefaultFirebaseOptions {
  static FirebaseOptions? get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    // Return null to fall back to native configuration (google-services.json) on Android/iOS
    return null;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDy_wYQzxhY9ow0lR-RU-zyVRXolr8jcCQ',
    appId: '1:351706371269:web:7e5ba2dcb1a308c6bbccac',
    messagingSenderId: '351706371269',
    projectId: 'finmeter-4aaa0',
    authDomain: 'finmeter-4aaa0.firebaseapp.com',
    storageBucket: 'finmeter-4aaa0.appspot.com',
  );
}
