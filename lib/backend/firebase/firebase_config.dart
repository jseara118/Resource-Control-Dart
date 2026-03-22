import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCnn-IbJuCg76K6rIemR5OxZgIjJj2M33I",
            authDomain: "proyecto-grupo-2-3b81f.firebaseapp.com",
            projectId: "proyecto-grupo-2-3b81f",
            storageBucket: "proyecto-grupo-2-3b81f.firebasestorage.app",
            messagingSenderId: "911871072356",
            appId: "1:911871072356:web:8faf0db1eb6980d405e771",
            measurementId: "G-SK0GWPW34S"));
  } else {
    await Firebase.initializeApp();
  }
}
