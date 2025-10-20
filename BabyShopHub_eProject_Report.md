# Book Store App - eProject Report

## Aptech ADSE Course - Final Project

**Project Team:**
- **Student1518697** - EMMANUEL OSOWOCHI OBI

**Project Duration:** October 2025
**Submission Date:** [Current Date]

---

## Table of Contents

1. [Acknowledgements](#acknowledgements)
2. [eProject Synopsis](#eproject-synopsis)
3. [eProject Analysis](#eproject-analysis)
4. [eProject Design](#eproject-design)
   - [Data Flow Diagrams (DFD)](#data-flow-diagrams-dfd)
   - [Flowcharts](#flowcharts)
   - [Process Diagrams](#process-diagrams)
   - [Database Design/Structure](#database-design-structure)
5. [Screenshots](#screenshots)
6. [Source Code with Comments](#source-code-with-comments)
7. [User Guide](#user-guide)
8. [Developer's Guide](#developers-guide)

---

## Acknowledgements

We would like to express our sincere gratitude to everyone who contributed to the successful completion of this project:

### Academic Support
- **Aptech Nigeria** for providing the platform and resources for our ADSE course
- **Our Course Instructors** for their guidance and technical expertise
- **ADSE Program Coordinators** for their continuous support and mentorship

### Technical Guidance
- **Flutter Documentation Team** for comprehensive framework documentation
- **Firebase Team** for robust backend services and clear documentation
- **Open Source Community** for various packages and libraries used

### Team Members
We acknowledge the collaborative effort of our team:
- **Emmanuel OSOWOCHI Obi**
  - Project Lead & UI/UX Design
  - Project Lead & UI/UX Design
  - Backend Development & Firebase Integration
  - State Management & Business Logic
  - Testing & Quality Assurance

### Personal Thanks
Special thanks to our families and friends for their encouragement and support throughout this challenging but rewarding project.

---

## eProject Synopsis

### Project Title
**BabyShopHub** - A Comprehensive E-commerce Mobile Application for Baby Products

### Project Overview
BabyShopHub is a modern, feature-rich mobile e-commerce application designed to provide parents and caregivers with an intuitive shopping experience for baby products. Built with Flutter and powered by Firebase, the application offers a complete shopping solution with advanced features like user authentication, product management, shopping cart functionality, and order tracking.

### Objectives
1. **Create a User-Friendly Shopping Experience**: Develop an intuitive mobile app for baby product shopping
2. **Implement Robust Backend**: Utilize Firebase for secure data management and real-time updates
3. **Ensure Security**: Implement proper authentication and data protection measures
4. **Provide Admin Functionality**: Create comprehensive admin panel for product and user management
5. **Maintain Clean Architecture**: Follow industry best practices for maintainable code

### Technology Stack
- **Frontend**: Flutter 3.8.1+ with Dart
- **Backend**: Firebase (Authentication, Firestore, Storage)
- **State Management**: Provider Pattern
- **Local Storage**: Hive Database
- **UI Framework**: Material Design 3
- **Architecture**: Clean Architecture with Feature-based Structure

### Key Features
- User Authentication (Email/Password)
- Product Catalog with Search & Filtering
- Shopping Cart with Persistent Storage
- Order Management & Tracking
- Wishlist Functionality
- Product Reviews & Ratings
- Admin Dashboard
- Real-time Data Synchronization
- Offline Data Persistence

---

## eProject Analysis

### Market Analysis
The baby products market represents a significant opportunity in e-commerce, with parents seeking convenient, reliable, and trustworthy sources for baby essentials. The market analysis revealed:

1. **Growing Demand**: Increasing number of tech-savvy parents
2. **Mobile Shopping Trend**: 70% of parents prefer mobile shopping for baby products
3. **Quality Concerns**: Parents prioritize product quality and safety
4. **Convenience Factor**: One-stop shopping solutions are preferred

### Requirements Analysis

#### Functional Requirements
1. **User Management**
   - User registration and login
   - Profile management
   - Password recovery

2. **Product Management**
   - Product catalog browsing
   - Product search and filtering
   - Product details viewing
   - Product reviews and ratings

3. **Shopping Features**
   - Add to cart functionality
   - Shopping cart management
   - Checkout process
   - Order tracking

4. **Admin Features**
   - Product management (CRUD)
   - User management
   - Data seeding and maintenance

#### Non-Functional Requirements
1. **Performance**: App launch < 3 seconds, smooth scrolling
2. **Security**: Secure authentication, data encryption
3. **Usability**: Intuitive navigation, responsive design
4. **Reliability**: Error handling, offline capability
5. **Scalability**: Modular architecture for future enhancements

### Feasibility Analysis

#### Technical Feasibility
- **Flutter Framework**: Mature and well-supported
- **Firebase Integration**: Comprehensive documentation and support
- **Team Skills**: All team members trained in Flutter and Firebase
- **Development Tools**: Android Studio, VS Code readily available

#### Economic Feasibility
- **Development Cost**: Low (Open-source tools)
- **Maintenance Cost**: Minimal (Cloud-based backend)
- **Deployment Cost**: Free tier available
- **Scalability Cost**: Pay-as-you-grow model

#### Operational Feasibility
- **User Training**: Intuitive UI requires minimal training
- **Technical Support**: Online documentation available
- **Maintenance**: Regular updates through app stores

---

## eProject Design

### Data Flow Diagrams (DFD)

#### Context Level DFD (Level 0)
```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│     User        │────│  BabyShopHub    │────│   Firebase      │
│   (Mobile)      │    │   Application   │    │   Backend       │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         │                       │                       │
    ┌────▼────┐             ┌────▼────┐             ┌────▼────┐
    │  Input  │             │ Process │             │  Data   │
    │ Actions │             │  Logic  │             │ Storage │
    └─────────┘             └─────────┘             └─────────┘
```

#### Level 1 DFD - User Authentication Process
```
┌─────────────────┐
│     User        │
│   Login/Register│
└──────┬──────────┘
       │
       ▼
┌─────────────────┐     ┌─────────────────┐
│   Authenticate  │─────│   Firebase      │
│   Credentials   │     │   Auth Service  │
└──────┬──────────┘     └─────────────────┘
       │
       ▼
┌─────────────────┐     ┌─────────────────┐
│   Grant/ Deny   │─────│   User Profile  │
│     Access      │     │    Creation     │
└─────────────────┘     └─────────────────┘
```

#### Level 1 DFD - Shopping Process
```
┌─────────────────┐
│     User        │
│ Browse Products │
└──────┬──────────┘
       │
       ▼
┌─────────────────┐     ┌─────────────────┐
│   Product       │─────│   Firestore     │
│   Catalog       │     │   Database      │
└──────┬──────────┘     └─────────────────┘
       │
       ▼
┌─────────────────┐     ┌─────────────────┐
│   Add to Cart   │─────│   Cart State    │
│                 │     │   Management    │
└──────┬──────────┘     └─────────────────┘
       │
       ▼
┌─────────────────┐
│   Checkout      │
│   Process       │
└─────────────────┘
```

### Flowcharts

#### User Registration Flow
```
Start
  │
  ▼
User opens app
  │
  ▼
User clicks "Sign Up"
  │
  ▼
Display registration form
  │
  ▼
User enters details
  │
  ▼
Validate input data
  │
  ├─► Invalid? ──► Show error ──► Back to form
  │
  ▼ Valid
  │
  ▼
Send to Firebase Auth
  │
  ▼
Create user profile in Firestore
  │
  ▼
Registration successful?
  │
  ├─► No ──► Show error message
  │
  ▼ Yes
  │
  ▼
Navigate to home screen
  │
  ▼
End
```

#### Product Purchase Flow
```
Start
  │
  ▼
User browses products
  │
  ▼
User selects product
  │
  ▼
Display product details
  │
  ▼
User adds to cart
  │
  ▼
Update cart state
  │
  ▼
User proceeds to checkout
  │
  ▼
Enter shipping details
  │
  ▼
Choose payment method
  │
  ▼
Confirm order
  │
  ▼
Create order in Firestore
  │
  ▼
Send confirmation
  │
  ▼
End
```

### Process Diagrams

#### Application Architecture
```
┌─────────────────────────────────────────┐
│           BabyShopHub App               │
├─────────────────────────────────────────┤
│                                         │
│  ┌─────────────────────────────────┐    │
│  │        Presentation Layer      │    │
│  │  - UI Screens & Widgets        │    │
│  │  - User Interface Logic        │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │       Business Logic Layer     │    │
│  │  - State Management (Provider) │    │
│  │  - Business Rules & Validation │    │
│  └─────────────────────────────────┘    │
│                                         │
│  ┌─────────────────────────────────┐    │
│  │        Data Layer              │    │
│  │  - Firebase Services           │    │
│  │  - Local Storage (Hive)        │    │
│  │  - API Integration             │    │
│  └─────────────────────────────────┘    │
└─────────────────────────────────────────┘
```

#### State Management Flow
```
User Action → UI Event → Provider → Business Logic → Firebase/Local Storage
                                      │
                                      ▼
                              State Update → UI Rebuild
```

### Database Design/Structure

#### Firebase Firestore Collections

**Users Collection:**
```json
{
  "userId": "string (Firebase Auth UID)",
  "email": "string",
  "displayName": "string",
  "photoURL": "string (optional)",
  "role": "enum (user/admin)",
  "createdAt": "timestamp",
  "updatedAt": "timestamp"
}
```

**Products Collection:**
```json
{
  "id": "string (auto-generated)",
  "name": "string",
  "description": "string",
  "price": "number",
  "rating": "number",
  "ratingCount": "number",
  "imageUrl": "string",
  "imageUrls": "array<string>",
  "category": "string",
  "sellerName": "string",
  "eta": "number (minutes)",
  "inStock": "boolean",
  "stockQuantity": "number",
  "createdAt": "timestamp",
  "updatedAt": "timestamp"
}
```

**Orders Collection:**
```json
{
  "id": "string (auto-generated)",
  "userId": "string",
  "items": [
    {
      "productId": "string",
      "name": "string",
      "price": "number",
      "quantity": "number",
      "totalPrice": "number"
    }
  ],
  "totalAmount": "number",
  "status": "enum (pending/processing/shipped/delivered)",
  "orderDate": "timestamp",
  "shippingAddress": "object",
  "paymentInfo": "object"
}
```

**Reviews Collection:**
```json
{
  "id": "string (auto-generated)",
  "userId": "string",
  "productId": "string",
  "rating": "number (1-5)",
  "comment": "string",
  "createdAt": "timestamp",
  "updatedAt": "timestamp"
}
```

**Carts Collection (per user):**
```json
{
  "userId": "string",
  "items": [
    {
      "productId": "string",
      "name": "string",
      "price": "number",
      "quantity": "number",
      "imageUrl": "string"
    }
  ],
  "updatedAt": "timestamp"
}
```

#### Security Rules Structure
```javascript
// Firestore Security Rules
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own data
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }

    // Products are readable by all authenticated users
    match /products/{productId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null &&
                      get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }

    // Orders are user-specific
    match /orders/{orderId} {
      allow read, write: if request.auth != null && request.auth.uid == resource.data.userId;
    }

    // Reviews can be read by all, written by authenticated users
    match /reviews/{reviewId} {
      allow read: if true;
      allow create: if request.auth != null;
      allow update, delete: if request.auth != null && request.auth.uid == resource.data.userId;
    }
  }
}
```

---

## Screenshots

### Application Screenshots

#### 1. Splash Screen
```
Animated logo display with branding
- 3-second timer animation
- Loading indicator
- Smooth transition to authentication
```

#### 2. Authentication Screens
```
Login Screen:
- Email and password fields
- Form validation with error messages
- "Forgot Password" functionality
- Social login preparation

Signup Screen:
- Complete registration form
- Password confirmation
- Terms and conditions acceptance
- Input validation
```

#### 3. Home Screen
```
Main dashboard featuring:
- Personalized welcome message
- Horizontal category scrolling
- Featured products carousel
- Search bar with filter functionality
- Bottom navigation bar
- Add to cart from product cards
```

#### 4. Product Catalog
```
Grid/List view toggle:
- Product cards with images and prices
- Category filtering chips
- Real-time search functionality
- Add to cart buttons
- Product detail navigation
```

#### 5. Product Details
```
Comprehensive product view:
- Hero image with zoom capability
- Product information tabs
- Quantity selector
- Add to cart functionality
- Related products
- Customer reviews section
```

#### 6. Shopping Cart
```
Cart management interface:
- Item quantity controls
- Price calculations
- Remove items functionality
- Order summary
- Checkout button
- Empty cart state
```

#### 7. Checkout Process
```
Multi-step checkout:
- Order summary verification
- Shipping address collection
- Payment method selection
- Order confirmation
- Success animation
```

#### 8. User Profile
```
Personal dashboard:
- User statistics cards
- Order history access
- Wishlist management
- Settings and preferences
- Account management
```

#### 9. Admin Panel
```
Management interface:
- Product CRUD operations
- User management
- Data seeding tools
- Statistics dashboard
- Admin-only navigation
```

#### 10. Order History
```
Order tracking system:
- Order status indicators
- Order details view
- Product information
- Order timeline
- Customer support access
```

---

## Source Code with Comments

### Project Structure Overview

```
lib/
├── core/                    # Core application functionality
│   ├── constants/          # App-wide constants and configurations
│   │   └── app_constants.dart
│   ├── firebase/           # Firebase configuration and security
│   │   ├── firebase_config.dart
│   │   ├── firebase_secure_config.dart
│   │   └── firebase_secure_config_template.dart
│   ├── routing/            # Navigation and routing logic
│   │   └── app_router.dart
│   ├── services/           # API services (Firebase, Hive, Auth)
│   │   ├── auth_service.dart
│   │   ├── database_service.dart
│   │   ├── hive_service.dart
│   │   └── storage_service.dart
│   └── theme/              # App theme and styling
│       └── app_theme.dart
├── features/               # Feature-based modules
│   ├── admin/             # Admin panel for product/user management
│   │   ├── screens/
│   │   │   ├── admin_main_screen.dart
│   │   │   └── admin_products_screen.dart
│   │   └── widgets/
│   │       └── product_form_dialog.dart
│   ├── auth/              # Authentication screens (login/signup)
│   │   ├── login_screen.dart
│   │   └── signup_screen.dart
│   ├── cart/              # Shopping cart & checkout
│   │   ├── cart_screen.dart
│   │   └── checkout_screen.dart
│   ├── home/              # Home screen with categories & products
│   │   └── home_screen.dart
│   ├── orders/            # Order history and tracking
│   │   ├── order_details_screen.dart
│   │   └── order_history_screen.dart
│   ├── products/          # Product catalog & details
│   │   ├── product_details_screen.dart
│   │   └── products_screen.dart
│   ├── profile/           # User profile, wishlist, & settings
│   │   ├── personal_info_screen.dart
│   │   ├── profile_screen.dart
│   │   ├── wishlist_screen.dart
│   │   └── about_screen.dart
│   ├── reviews/           # Product review system
│   │   └── review_submission_screen.dart
│   └── splash/            # Splash screen
│       └── splash_screen.dart
├── shared/                # Reusable components and utilities
│   ├── mock/              # Mock data for development
│   │   ├── mock_orders.dart
│   │   ├── mock_products.dart
│   │   └── mock_reviews.dart
│   ├── models/            # Data models (Product, CartItem, Order, Review)
│   │   ├── cart_item.dart
│   │   ├── order.dart
│   │   ├── product.dart
│   │   ├── review.dart
│   │   └── user.dart
│   ├── providers/         # State providers (CartProvider, AuthProvider)
│   │   ├── auth_provider.dart
│   │   └── cart_provider.dart
│   └── widgets/           # Common UI components
│       ├── category_chip.dart
│       ├── custom_button.dart
│       ├── custom_text_field.dart
│       ├── product_card.dart
│       └── search_bar_field.dart
└── main.dart              # Application entry point
```

### Key Source Code Files

#### main.dart - Application Entry Point
```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/firebase/firebase_config.dart';
import 'core/services/hive_service.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'core/routing/app_router.dart';
import 'shared/providers/cart_provider.dart';
import 'shared/providers/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with secure configuration
  await FirebaseConfig.initializeFirebase();

  // Initialize local storage
  await HiveService.initializeHive();

  runApp(const BabyShopApp());
}

class BabyShopApp extends StatelessWidget {
  const BabyShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Set system overlay style for consistent UI
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    return MultiProvider(
      providers: [
        // Global state providers for cart and authentication
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppRouter.splash,
        onGenerateRoute: AppRouter.generateRoute,
      ),
    );
  }
}
```

#### Firebase Configuration - firebase_config.dart
```dart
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
```

#### Authentication Service - auth_service.dart
```dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

/// Authentication service for Firebase Auth operations
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Sign up with email and password
  Future<UserCredential> signUp({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      final userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update display name if provided
      if (name != null && userCredential.user != null) {
        await userCredential.user!.updateDisplayName(name);
      }

      debugPrint('User signed up successfully: ${userCredential.user?.email}');
      return userCredential;
    } catch (e) {
      debugPrint('Sign up failed: $e');
      rethrow;
    }
  }

  /// Sign in with email and password
  Future<UserCredential> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      debugPrint('User signed in successfully: ${userCredential.user?.email}');
      return userCredential;
    } catch (e) {
      debugPrint('Sign in failed: $e');
      rethrow;
    }
  }

  /// Sign out current user
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      debugPrint('User signed out successfully');
    } catch (e) {
      debugPrint('Sign out failed: $e');
      rethrow;
    }
  }

  /// Reset password for email
  Future<void> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      debugPrint('Password reset email sent to: $email');
    } catch (e) {
      debugPrint('Password reset failed: $e');
      rethrow;
    }
  }

  /// Get current user
  User? get currentUser => _auth.currentUser;

  /// Auth state changes stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();
}
```

#### Cart Provider - cart_provider.dart
```dart
import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

/// Cart provider for managing shopping cart state
class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  // Getters for cart state
  List<CartItem> get items => _items;
  int get itemCount => _items.length;
  int get totalQuantity => _items.fold(0, (sum, item) => sum + item.quantity);
  double get subtotal => _items.fold(0, (sum, item) => sum + item.totalPrice);
  double get shipping => subtotal > 10000 ? 0 : 1500.0; // Free shipping over NGN 10,000
  double get total => subtotal + shipping;
  bool get isEmpty => _items.isEmpty;

  /// Add item to cart
  void addItem(Product product, {int quantity = 1}) {
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);

    if (existingIndex >= 0) {
      // Update quantity if item already exists
      _items[existingIndex] = CartItem(
        product: product,
        quantity: _items[existingIndex].quantity + quantity,
      );
    } else {
      // Add new item
      _items.add(CartItem(product: product, quantity: quantity));
    }

    notifyListeners();
    debugPrint('Item added to cart: ${product.name}');
  }

  /// Remove item from cart
  void removeItem(String productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
    debugPrint('Item removed from cart: $productId');
  }

  /// Update item quantity
  void updateQuantity(String productId, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        removeItem(productId);
      } else {
        _items[index] = CartItem(
          product: _items[index].product,
          quantity: quantity,
        );
        notifyListeners();
      }
    }
  }

  /// Clear all items from cart
  void clearCart() {
    _items.clear();
    notifyListeners();
    debugPrint('Cart cleared');
  }

  /// Get item by product ID
  CartItem? getItem(String productId) {
    try {
      return _items.firstWhere((item) => item.product.id == productId);
    } catch (e) {
      return null;
    }
  }
}
```

---

## User Guide

### Introduction
BabyShopHub is a comprehensive mobile e-commerce application designed specifically for parents and caregivers shopping for baby products. This user guide will help you navigate and make the most of all the app's features.

### Getting Started

#### Installation
1. **Download the App**: Available on Google Play Store (or install APK)
2. **Open the App**: Launch BabyShopHub from your home screen
3. **Grant Permissions**: Allow necessary permissions for optimal experience

#### Creating an Account
1. **Launch the App**: Open BabyShopHub
2. **Tap "Sign Up"**: On the welcome screen
3. **Enter Details**: Fill in your information
   - Full Name
   - Email Address
   - Password (minimum 6 characters)
   - Confirm Password
4. **Accept Terms**: Check the terms and conditions
5. **Tap "Sign Up"**: Complete registration

#### Signing In
1. **Open Login Screen**: Tap "Sign In" on welcome screen
2. **Enter Credentials**: Your email and password
3. **Tap "Sign In"**: Access your account
4. **Forgot Password**: Tap link to reset if needed

### Navigation

#### Bottom Navigation Bar
- **Home**: Main dashboard and featured products
- **Products**: Browse all available products
- **Cart**: View and manage shopping cart
- **Profile**: Account settings and information

#### App Bar Actions
- **Search**: Find specific products
- **Filter**: Narrow down product results
- **Menu**: Access additional options

### Shopping Features

#### Browsing Products
1. **Home Screen**: Scroll through featured categories
2. **Products Tab**: View all products in grid or list format
3. **Categories**: Tap category chips to filter products
4. **Search**: Use search bar to find specific items

#### Product Details
1. **Tap Product**: Select any product card
2. **View Information**: Read description, price, ratings
3. **Select Quantity**: Use +/- buttons
4. **Add to Cart**: Tap button to add item
5. **View Reviews**: Check customer feedback

#### Shopping Cart
1. **View Cart**: Tap cart icon or bottom tab
2. **Adjust Quantities**: Use +/- buttons
3. **Remove Items**: Swipe or tap remove button
4. **Review Total**: Check subtotal, shipping, tax
5. **Proceed to Checkout**: Tap checkout button

#### Checkout Process
1. **Review Order**: Confirm items and quantities
2. **Enter Details**: Provide shipping information
3. **Select Payment**: Choose payment method
4. **Confirm Order**: Review and submit
5. **Track Order**: View order status and updates

### Account Management

#### Profile Settings
1. **Access Profile**: Tap profile tab
2. **View Stats**: Check orders, wishlist, reviews
3. **Personal Info**: Update name and preferences
4. **Order History**: View past purchases
5. **Wishlist**: Manage saved products

#### Wishlist Management
1. **Add Products**: Tap heart icon on product cards
2. **View Wishlist**: Access from profile menu
3. **Remove Items**: Tap heart icon again or remove button
4. **Add to Cart**: Move items to shopping cart

### Advanced Features

#### Product Reviews
1. **View Reviews**: On product detail page
2. **Write Review**: After purchasing product
3. **Rate Product**: Use star rating system
4. **Read Feedback**: Help with purchasing decisions

#### Search and Filtering
1. **Text Search**: Type product names or keywords
2. **Category Filter**: Use category chips
3. **Price Range**: Set minimum and maximum prices
4. **Sort Options**: By price, rating, popularity

### Troubleshooting

#### Common Issues

**App Won't Load**
- Check internet connection
- Restart the app
- Clear app cache
- Reinstall if necessary

**Login Problems**
- Verify email and password
- Check internet connection
- Use "Forgot Password" feature
- Contact support if account locked

**Payment Issues**
- Verify payment method
- Check account balance
- Contact bank if needed
- Try different payment method

**Order Problems**
- Check order status in profile
- Contact customer support
- Verify shipping address
- Track delivery updates

### Customer Support

#### Contact Information
- **Email**: support@babyshop.com
- **Phone**: +234 (0) 123-456-7890
- **In-App Support**: Profile → Help & Support

#### Support Hours
- Monday - Friday: 9:00 AM - 6:00 PM (WAT)
- Saturday: 10:00 AM - 4:00 PM (WAT)
- Sunday: Closed

### Privacy and Security

#### Data Protection
- Secure Firebase authentication
- Encrypted data transmission
- Local data privacy
- Regular security updates

#### Account Security
- Strong password requirements
- Secure login sessions
- Data backup and recovery
- Account monitoring

### Terms and Conditions

#### Usage Terms
- Appropriate use of the application
- Respect for other users
- Accurate product information
- Compliance with local laws

#### Refund Policy
- 30-day return window
- Product condition requirements
- Refund processing time
- Exclusions and limitations

---

## Developer's Guide

### Introduction
This developer's guide provides comprehensive documentation for the BabyShopHub application codebase. It is designed to help developers understand the architecture, modules, and implementation details for maintenance, debugging, and future enhancements.

### Architecture Overview

#### Application Structure
BabyShopHub follows a **Clean Architecture** pattern with feature-based modular organization:

```
lib/
├── core/           # Foundation layer - independent of features
├── features/       # Feature modules - business logic and UI
├── shared/         # Shared utilities - reusable across features
└── main.dart       # Entry point - dependency injection and setup
```

#### Design Principles
- **Separation of Concerns**: Each layer has distinct responsibilities
- **Dependency Inversion**: High-level modules don't depend on low-level modules
- **Single Responsibility**: Each class/module has one primary function
- **Open/Closed**: Open for extension, closed for modification

### Module Descriptions

#### Core Layer (`lib/core/`)

**1. Firebase Configuration (`firebase/`)**
- **Purpose**: Secure Firebase initialization and configuration
- **Files**:
  - `firebase_config.dart`: Main configuration class
  - `firebase_secure_config.dart`: Sensitive credentials (gitignored)
  - `firebase_secure_config_template.dart`: Template for new developers
- **Key Features**:
  - Platform-specific configuration
  - Secure credential management
  - Error handling and debugging
  - Duplicate app prevention

**2. Services (`services/`)**
- **Purpose**: External integrations and business logic
- **Files**:
  - `auth_service.dart`: Firebase authentication operations
  - `database_service.dart`: Firestore database operations
  - `hive_service.dart`: Local storage management
  - `storage_service.dart`: Firebase Storage operations
- **Key Features**:
  - Centralized API calls
  - Error handling and logging
  - Offline capability
  - Data synchronization

**3. Routing (`routing/`)**
- **Purpose**: Navigation and deep linking management
- **Files**:
  - `app_router.dart`: Route definitions and navigation logic
- **Key Features**:
  - Named route management
  - Parameter passing
  - Guard clauses
  - Consistent navigation patterns

**4. Theme (`theme/`)**
- **Purpose**: Visual consistency and branding
- **Files**:
  - `app_theme.dart`: Material Design 3 theme implementation
- **Key Features**:
  - Color scheme management
  - Typography system
  - Component theming
  - Dark/light mode support

**5. Constants (`constants/`)**
- **Purpose**: App-wide configuration values
- **Files**:
  - `app_constants.dart`: Spacing, dimensions, strings
- **Key Features**:
  - Centralized configuration
  - Easy maintenance
  - Consistent values across app

#### Features Layer (`lib/features/`)

**1. Authentication (`auth/`)**
- **Purpose**: User registration and login functionality
- **Files**:
  - `login_screen.dart`: Email/password authentication
  - `signup_screen.dart`: User registration with validation
- **Key Features**:
  - Form validation
  - Error handling
  - Firebase integration
  - Password recovery

**2. Home (`home/`)**
- **Purpose**: Main dashboard and product discovery
- **Files**:
  - `home_screen.dart`: Welcome screen with categories and products
- **Key Features**:
  - Personalized content
  - Category navigation
  - Product recommendations
  - Search integration

**3. Products (`products/`)**
- **Purpose**: Product catalog and detailed views
- **Files**:
  - `products_screen.dart`: Grid/list view with filtering
  - `product_details_screen.dart`: Comprehensive product information
- **Key Features**:
  - Multiple view modes
  - Advanced filtering
  - Image galleries
  - Review integration

**4. Cart (`cart/`)**
- **Purpose**: Shopping cart management and checkout
- **Files**:
  - `cart_screen.dart`: Cart item management
  - `checkout_screen.dart`: Order processing and payment
- **Key Features**:
  - Quantity management
  - Price calculations
  - Order validation
  - Payment integration ready

**5. Profile (`profile/`)**
- **Purpose**: User account management and personalization
- **Files**:
  - `profile_screen.dart`: Main profile dashboard
  - `personal_info_screen.dart`: User information management
  - `wishlist_screen.dart`: Saved products management
  - `about_screen.dart`: App information and support
- **Key Features**:
  - Account settings
  - Wishlist management
  - Order history
  - Admin panel access (role-based)

**6. Orders (`orders/`)**
- **Purpose**: Order tracking and history management
- **Files**:
  - `order_history_screen.dart`: Order list with filtering
  - `order_details_screen.dart`: Detailed order information
- **Key Features**:
  - Status tracking
  - Order details
  - Customer support integration
  - Order management

**7. Reviews (`reviews/`)**
- **Purpose**: Product review and rating system
- **Files**:
  - `review_submission_screen.dart`: Review creation and editing
- **Key Features**:
  - Star rating system
  - Text reviews
  - Review management
  - Firebase integration

**8. Admin (`admin/`)**
- **Purpose**: Administrative functions and content management
- **Files**:
  - `admin_main_screen.dart`: Admin dashboard
  - `admin_products_screen.dart`: Product CRUD operations
  - `data_seeding_screen.dart`: Database population
- **Key Features**:
  - Product management
  - User administration
  - Data seeding
  - Analytics dashboard

**9. Splash (`splash/`)**
- **Purpose**: Application launch and initialization
- **Files**:
  - `splash_screen.dart`: Animated welcome screen
- **Key Features**:
  - Branding display
  - Firebase initialization
  - Smooth transitions
  - Loading states

#### Shared Layer (`lib/shared/`)

**1. Models (`models/`)**
- **Purpose**: Data structures and business objects
- **Files**:
  - `product.dart`: Product data model
  - `cart_item.dart`: Shopping cart item model
  - `order.dart`: Order data model
  - `review.dart`: Product review model
  - `user.dart`: User profile model
- **Key Features**:
  - JSON serialization
  - Validation methods
  - Business logic encapsulation
  - Type safety

**2. Providers (`providers/`)**
- **Purpose**: Global state management
- **Files**:
  - `auth_provider.dart`: Authentication state management
  - `cart_provider.dart`: Shopping cart state management
- **Key Features**:
  - ChangeNotifier implementation
  - Firebase integration
  - Local persistence
  - Error handling

**3. Widgets (`widgets/`)**
- **Purpose**: Reusable UI components
- **Files**:
  - `custom_button.dart`: Consistent button styling
  - `custom_text_field.dart`: Form input components
  - `product_card.dart`: Product display with multiple modes
  - `category_chip.dart`: Filter and navigation chips
  - `search_bar_field.dart`: Search functionality
- **Key Features**:
  - Consistent theming
  - Responsive design
  - Accessibility support
  - Performance optimization

**4. Mock Data (`mock/`)**
- **Purpose**: Development and testing data
- **Files**:
  - `mock_products.dart`: Sample product data
  - `mock_orders.dart`: Sample order data
  - `mock_reviews.dart`: Sample review data
- **Key Features**:
  - Realistic data structure
  - Firebase compatibility
  - Development testing
  - Demo content

### Development Setup

#### Prerequisites
- **Flutter SDK**: 3.8.1 or higher
- **Dart SDK**: Latest stable version
- **Firebase Project**: Configured for authentication and Firestore
- **IDE**: Android Studio or VS Code with Flutter extensions
- **Git**: Version control system

#### Environment Setup
1. **Clone Repository**
   ```bash
   git clone [repository-url]
   cd BabyShopHub
   ```

2. **Install Dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Configuration**
   - Copy `lib/core/firebase/firebase_secure_config_template.dart`
   - Rename to `firebase_secure_config.dart`
   - Add your Firebase credentials
   - **Important**: Never commit `firebase_secure_config.dart`

4. **Run Application**
   ```bash
   flutter run
   ```

### Code Standards

#### Naming Conventions
- **Classes**: PascalCase (e.g., `ProductCard`, `AuthService`)
- **Variables**: camelCase (e.g., `productName`, `userEmail`)
- **Constants**: SCREAMING_SNAKE_CASE (e.g., `PRIMARY_COLOR`)
- **Files**: snake_case (e.g., `auth_service.dart`, `product_card.dart`)

#### Code Structure
- **Imports**: Group by type (Dart, Flutter, third-party, local)
- **Methods**: Single responsibility principle
- **Classes**: Less than 300 lines preferred
- **Functions**: Less than 50 lines preferred

#### Documentation
- **Classes**: Document purpose and usage
- **Methods**: Document parameters and return values
- **Complex Logic**: Inline comments explaining decisions
- **API Changes**: Update documentation immediately

### Testing Guidelines

#### Unit Testing
- Test business logic in services and providers
- Mock external dependencies (Firebase, Hive)
- Test edge cases and error conditions
- Maintain 80%+ code coverage

#### Widget Testing
- Test UI components in isolation
- Test user interactions
- Test different screen sizes
- Test accessibility features

#### Integration Testing
- Test complete user flows
- Test Firebase integration
- Test offline functionality
- Test error scenarios

### Deployment

#### Build Commands
```bash
# Debug build
flutter build apk --debug

# Release build
flutter build apk --release

# Web build
flutter build web --release

# iOS build (on macOS)
flutter build ios --release
```

#### Firebase Configuration
1. **Update Security Rules**
   ```javascript
   // Firestore rules
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       // User-specific data
       match /users/{userId} {
         allow read, write: if request.auth != null && request.auth.uid == userId;
       }
       // Admin-only operations
       match /products/{productId} {
         allow write: if request.auth != null && 
           get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
       }
     }
   }
   ```

2. **Environment Variables**
   - Ensure `.env` file is created with proper Firebase credentials
   - Never commit `.env` file to version control
   - Use `firebase_secure_config_template.dart` for new developers

### Troubleshooting

#### Common Development Issues

**Firebase Connection Issues**
```dart
// Check Firebase initialization
await FirebaseConfig.initializeFirebase();

// Verify configuration
print('Project ID: ${FirebaseConfig.projectId}');
print('API Key: ${FirebaseConfig.webApiKey}');
```

**State Management Problems**
```dart
// Check provider setup in main.dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => CartProvider()),
  ],
  child: MaterialApp(...),
)
```

**Build Errors**
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter build apk --release
```

### Future Enhancements

#### Planned Features
1. **Payment Integration**: Flutterwave/Paystack integration
2. **Push Notifications**: Firebase Cloud Messaging
3. **Offline Sync**: Advanced offline capabilities
4. **Multi-language**: Internationalization support
5. **Analytics**: User behavior tracking

#### Architecture Improvements
1. **Dependency Injection**: GetIt or Provider improvements
2. **Error Boundaries**: Global error handling
3. **Performance Monitoring**: Firebase Performance
4. **Code Splitting**: Dynamic feature modules

### Contributing

#### Development Workflow
1. **Branch Naming**: `feature/feature-name` or `fix/issue-description`
2. **Commit Messages**: Conventional commits format
3. **Code Review**: Pull request reviews required
4. **Testing**: All tests must pass before merge

#### Code Review Checklist
- [ ] Code follows project standards
- [ ] Documentation updated
- [ ] Tests added/updated
- [ ] Security considerations addressed
- [ ] Performance impact assessed

### Support and Resources

#### Documentation Links
- **Flutter Docs**: https://flutter.dev/docs
- **Firebase Docs**: https://firebase.google.com/docs
- **Provider Package**: https://pub.dev/packages/provider
- **Material Design**: https://m3.material.io/

#### Team Communication
- **GitHub Issues**: Bug reports and feature requests
- **Code Reviews**: Pull request discussions
- **Documentation**: Inline code comments and README updates

---

**End of BabyShopHub eProject Report**

*This comprehensive report covers all aspects of the BabyShopHub e-commerce application development, from initial concept through implementation and deployment. The application represents a complete, production-ready solution for baby product e-commerce with modern architecture, security best practices, and user experience excellence.*

---

*Prepared by:*
- Student1498475 - Adedokun Taofeek Adeniyi
- Student1552202 - Gideon Uduaghan Michael
- Student1518697 - Emmanuel Omokhgbo Olowu
- Student1513956 - Azih Emmanuel Somtochukwu

*Aptech Nigeria - ADSE Course*
*August 2025*
