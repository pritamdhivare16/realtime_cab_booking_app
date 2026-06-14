import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for iOS.',
        );
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macOS.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for Windows.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for Linux.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // 🔹 Web Firebase configuration (from JS config)
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyDz-gR54VzH4DcQCAaD0v4eKTNEIHtcc0U",
    authDomain: "tradelinenew.firebaseapp.com",
    projectId: "tradelinenew",
    storageBucket: "tradelinenew.firebasestorage.app",
    messagingSenderId: "550362809533",
    appId: "1:550362809533:web:a6a434749f864a258123d4",
    measurementId: "G-Q0MC9P58P5",
  );

  // 🔹 Android Firebase configuration
  // ⚠️ Replace appId with Android appId from Firebase Console if different
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyDz-gR54VzH4DcQCAaD0v4eKTNEIHtcc0U",
    authDomain: "tradelinenew.firebaseapp.com",
    projectId: "tradelinenew",
    storageBucket: "tradelinenew.firebasestorage.app",
    messagingSenderId: "550362809533",
    appId: "1:550362809533:web:a6a434749f864a258123d4",
    measurementId: "G-Q0MC9P58P5",
  );
}
