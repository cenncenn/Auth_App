import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
        return macOS;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        throw UnsupportedError('DefaultFirebaseOptions are not supported for this platform.');
    }
  }

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'your-ios-api-key',
    appId: 'your-ios-app-id',
    messagingSenderId: 'your-ios-messaging-sender-id',
    projectId: 'your-ios-project-id',
    iosBundleId: 'your-ios-bundle-id',  // For iOS
    storageBucket: 'your-ios-storage-bucket', // For iOS
    measurementId: 'your-ios-measurement-id', // For Analytics (iOS)
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'your-android-api-key',
    appId: 'your-android-app-id',
    messagingSenderId: 'your-android-sender-id',
    projectId: 'your-android-project-id',
    storageBucket: 'your-android-storage-bucket', // For Android
    measurementId: 'your-android-measurement-id', // For Analytics (Android)
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'your-web-api-key',
    appId: 'your-web-app-id',
    messagingSenderId: 'your-web-sender-id',
    projectId: 'your-web-project-id',
    storageBucket: 'your-web-storage-bucket', // For Web
    measurementId: 'your-web-measurement-id', // For Analytics (Web)
  );

  static const FirebaseOptions macOS = FirebaseOptions(
    apiKey: 'your-macos-api-key',
    appId: 'your-macos-app-id',
    messagingSenderId: 'your-macos-sender-id',
    projectId: 'your-macos-project-id',
    storageBucket: 'your-macos-storage-bucket', // For macOS
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'your-windows-api-key',
    appId: 'your-windows-app-id',
    messagingSenderId: 'your-windows-sender-id',
    projectId: 'your-windows-project-id',
    storageBucket: 'your-windows-storage-bucket', // For Windows
  );

  static const FirebaseOptions linux = FirebaseOptions(
    apiKey: 'your-linux-api-key',
    appId: 'your-linux-app-id',
    messagingSenderId: 'your-linux-sender-id',
    projectId: 'your-linux-project-id',
    storageBucket: 'your-linux-storage-bucket', // For Linux
  );
}