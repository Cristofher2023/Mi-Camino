import 'dart:io';

import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (Platform.isAndroid) {
      return android;
    }
    if (Platform.isIOS) {
      return ios;
    }
    throw UnsupportedError(
      'DefaultFirebaseOptions are not supported for this platform.',
    );
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyANPQcCCG-c-W_XXXXXXXXXXX', // TODO: Reemplazar
    appId: '1:YOUR_PROJECT_ID:android:XXXXXXXXXXXXXXXX',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'mi-camino-prod',
    storageBucket: 'mi-camino-prod.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBNPQcCCG-c-W_XXXXXXXXXXX', // TODO: Reemplazar
    appId: '1:YOUR_PROJECT_ID:ios:XXXXXXXXXXXXXXXX',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'mi-camino-prod',
    storageBucket: 'mi-camino-prod.appspot.com',
    iosBundleId: 'com.micamino.app',
  );
}
