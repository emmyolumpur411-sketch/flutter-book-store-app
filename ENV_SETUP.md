# Environment Setup Guide

## 🔐 Sensitive Information Security

All sensitive information (API keys, credentials) has been moved to environment variables to prevent accidental commits.

## 📋 Required Environment Variables

Create a `.env` file in the root directory with the following content:

```env
FIREBASE_PROJECT_ID=baby-shop-hub-1e1da
FIREBASE_WEB_API_KEY=AIzaSyB1L5Tf_ZlmrmZoelYLDciEiiEGo74nKGQ
FIREBASE_ANDROID_API_KEY=AIzaSyB3UIdY-w3wVDxCG6KthEibxIdqPQri_xs
FIREBASE_MESSAGING_SENDER_ID=1095232817817
FIREBASE_WEB_APP_ID=1:1095232817817:ios:da83e061f517528889c608
FIREBASE_ANDROID_APP_ID=1:1095232817817:android:a70265b5cebcca3189c608
```

## 🔧 Changes Made

### 1. Firebase Configuration
- **Before**: Hardcoded API keys in `lib/core/firebase/firebase_config.dart`
- **After**: Environment variables loaded via `flutter_dotenv`

### 2. Demo Credentials
- **Before**: `admin@babyshop.com` / `admin123`
- **After**: `admin@example.com` / `admin123`

### 3. Dependencies Added
- `flutter_dotenv: ^5.1.0` for environment variable management

## 🚀 Setup Instructions

1. **Create `.env` file** in the root directory with your Firebase configuration
2. **Install dependencies**: `flutter pub get`
3. **Run the app**: `flutter run`

## 📝 Notes

- The `.env` file is **NOT** committed to version control
- Each developer must create their own `.env` file with their Firebase configuration
- Demo admin credentials in the data seeding screen use generic values now

## ⚠️ Important

**Before committing, ensure:**
- No API keys are hardcoded in the code
- No real email addresses are in the codebase
- No sensitive credentials are committed

The app will now fail to run if the `.env` file is missing, which prevents accidental deployment without proper configuration.
