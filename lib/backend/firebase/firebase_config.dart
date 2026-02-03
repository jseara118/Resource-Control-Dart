import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDD0O4dMOU-7BUwUCbAsirNkZ8myzeEm18",
            authDomain: "resource-control-b1d1c.firebaseapp.com",
            projectId: "resource-control-b1d1c",
            storageBucket: "resource-control-b1d1c.firebasestorage.app",
            messagingSenderId: "13959398988",
            appId: "1:13959398988:web:ced300bf67abd71dc616e9",
            measurementId: "G-S3G7CQH0BF"));
  } else {
    await Firebase.initializeApp();
  }
}
