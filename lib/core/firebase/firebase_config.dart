import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

// Import the secure configuration (this file should be gitignored)
import 'firebase_secure_config.dart';

class FirebaseConfig {
  // Get configuration from secure config file
  static String get projectId => FirebaseSecureConfig.projectId;
  static String get webApiKey => FirebaseSecureConfig.webApiKey;
  static String get androidApiKey => FirebaseSecureConfig.androidApiKey;
  static String get messagingSenderId => FirebaseSecureConfig.messagingSenderId;
  static String get webAppId => FirebaseSecureConfig.webAppId;
  static String get androidAppId => FirebaseSecureConfig.androidAppId;

  static Future<FirebaseApp> initializeFirebase() async {
    try {
      // Check if Firebase is already initialized
      if (Firebase.apps.isNotEmpty) {
        debugPrint('Firebase already initialized, returning existing app');
        return Firebase.apps.first;
      }

      // Get platform-specific configuration
      final apiKey = kIsWeb ? webApiKey : androidApiKey;
      final appId = kIsWeb ? webAppId : androidAppId;

      // Debug: Print what platform we're on and what config we're using
      debugPrint('Platform: ${kIsWeb ? 'Web' : 'Mobile'}');
      debugPrint('Project ID: $projectId');
      debugPrint('API Key: $apiKey');
      debugPrint('App ID: $appId');

      // Try to initialize Firebase with proper options for all platforms
      final app = await Firebase.initializeApp(
        options: kIsWeb
            ? FirebaseOptions(
                apiKey: apiKey,
                appId: appId,
                messagingSenderId: messagingSenderId,
                projectId: projectId,
                authDomain: '$projectId.firebaseapp.com',
                storageBucket: '$projectId.firebasestorage.app',
              )
            : null, // For mobile, Firebase will use native config files
      );

      debugPrint('Firebase initialized successfully');
      debugPrint('Firebase App ID: ${app.options.appId}');
      return app;
    } catch (e) {
      // Handle duplicate app error gracefully
      if (e.toString().contains('duplicate-app')) {
        debugPrint('Firebase duplicate app detected, returning existing app');
        return Firebase.apps.first;
      }

      debugPrint('Firebase initialization failed: $e');
      debugPrint('Full error details: $e');

      // Provide helpful error message
      if (e.toString().contains('api-key-not-valid')) {
        debugPrint('❌ API Key Error: Please check your Firebase Console');
        debugPrint('   1. Go to Firebase Console → Project Settings → General');
        debugPrint('   2. Check the API key under "Your apps"');
        debugPrint('   3. Ensure the key matches your config files');
      }

      rethrow;
    }
  }
}
