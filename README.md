# Baby Shop Hub

A modern, feature-rich mobile application for baby products shopping, built with Flutter.

## About

BabyShopHub is a comprehensive e-commerce mobile application designed to provide parents with easy access to quality baby products. The app features a clean, intuitive interface with modern design principles and follows industry best practices.

## Features

### ✅ Core E-commerce Features (Complete)
- **Home Screen**: Personalized welcome with categories and featured products
- **Product Catalog**: Grid/list view toggle with search and filtering
- **Shopping Cart**: Full cart management with quantity controls
- **Product Details**: Comprehensive product information with add to cart
- **Checkout Flow**: Complete order processing with validation
- **User Profile**: Stats dashboard and comprehensive settings menu
- **Smart Search**: Real-time product search across all categories
- **Category Filtering**: Horizontal scrolling category chips

### ✅ Advanced Features (Complete)
- **Firebase Backend**: Complete integration with Firestore, Auth, and Storage
- **User Authentication**: Email/password authentication with Firebase Auth
- **Admin Panel**: Product management, user management, and data seeding
- **Wishlist System**: Add/remove products with persistent storage
- **Product Reviews**: Submit and display product reviews with ratings
- **Order Management**: Complete order history and tracking system
- **Data Persistence**: Hive-based local storage with Firebase sync

### ✅ Technical Features (Complete)
- **Global State Management**: Provider-based cart state across all screens
- **Advanced Navigation**: Seamless routing with named routes and deep linking
- **Material Design 3**: Complete UI implementation with brand consistency
- **Responsive Design**: Optimized for all screen sizes and orientations
- **Performance Optimized**: Efficient rendering and state management
- **Error Handling**: Comprehensive validation and user feedback
- **Reusable Components**: Modular widget library for maintainability
- **Security**: Secure Firebase configuration with environment variables

### ✅ User Experience Features (Complete)
- **Add to Cart from Listings**: Direct cart addition without viewing details
- **Smart Snackbars**: Contextual feedback with action buttons
- **Empty States**: Beautiful empty cart and search states
- **Real-time Updates**: Live cart updates across all screens
- **Smooth Animations**: Professional transitions and loading states
- **Consistent Design**: Unified visual language throughout the app
- **Role-Based Access**: Admin and regular user interfaces

### ✅ Backend Integration (Complete)
- **Firebase Authentication**: Secure user authentication and authorization
- **Cloud Firestore**: Real-time database for products, orders, and reviews
- **Firebase Storage**: Image upload and management system
- **Local Storage**: Hive-based offline data persistence
- **Admin Dashboard**: Complete product and user management interface

## Project Structure ✅ (Complete Implementation)

```
lib/
├── core/                    # Core application functionality ✅
│   ├── constants/          # App-wide constants and configurations ✅
│   ├── firebase/           # Firebase configuration and security ✅
│   ├── routing/            # Navigation and routing logic ✅
│   ├── services/           # API services (Firebase, Hive, Auth) ✅
│   └── theme/              # App theme and styling ✅
├── features/               # Feature-based modules ✅
│   ├── admin/             # Admin panel for product/user management ✅
│   │   ├── screens/       # Admin dashboard and management screens ✅
│   │   └── widgets/       # Admin-specific widgets ✅
│   ├── auth/              # Authentication screens (login/signup) ✅
│   ├── cart/              # Shopping cart & checkout ✅
│   ├── home/              # Home screen with categories & products ✅
│   ├── orders/            # Order history and tracking ✅
│   ├── products/          # Product catalog & details ✅
│   ├── profile/           # User profile, wishlist, & settings ✅
│   ├── reviews/           # Product review system ✅
│   └── splash/            # Splash screen ✅
├── shared/                 # Reusable components and utilities ✅
│   ├── mock/              # Mock data for development ✅
│   ├── models/            # Data models (Product, CartItem, Order, Review) ✅
│   ├── providers/         # State providers (CartProvider, AuthProvider) ✅
│   └── widgets/           # Common UI components ✅
└── main.dart              # Application entry point ✅
```

## Design System

### Colors
- **Primary Green**: `#129575` - Main brand color
- **Secondary Orange**: `#F57C00` - Accent color for CTAs
- **Background**: `#FAFAFA` - Light background
- **Text Primary**: `#212121` - Main text color
- **Text Secondary**: `#757575` - Secondary text color

### Typography
- **Headline Large**: 32px, Bold
- **Headline Medium**: 24px, Semi-bold
- **Body Large**: 16px, Regular
- **Body Medium**: 14px, Regular
- **Label Large**: 16px, Semi-bold

### Components
- Rounded corners (12px radius)
- Consistent spacing (8px, 16px, 24px, 32px)
- Material Design 3 compliance
- Smooth animations and transitions

## Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Git

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Git
- Firebase project (for full functionality)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/zeddyemy/Baby-Shop-Hub.git
   cd Baby-Shop-Hub
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Firebase Setup** (Required for full functionality)
   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Enable Authentication and Firestore Database
   - Add your Firebase configuration to the secure config file

4. **Run the app**
   ```bash
   flutter run
   ```

### Development Setup

1. **Open the project** in your preferred IDE
2. **Ensure Flutter SDK** is properly configured
3. **Run `flutter doctor`** to verify setup
4. **Configure Firebase** for backend features
5. **Start developing!**

### Firebase Configuration

The app uses secure Firebase configuration:

- **Configuration files**: `lib/core/firebase/firebase_secure_config.dart`
- **Template file**: `lib/core/firebase/firebase_secure_config_template.dart`
- **Security**: Real credentials are gitignored for security

**For new developers:**
1. Copy `firebase_secure_config_template.dart` to `firebase_secure_config.dart`
2. Add your Firebase project credentials
3. Never commit the `firebase_secure_config.dart` file 

## Screenshots

### Splash Screen
- Animated logo and branding
- 3-second timer before navigation
- Loading indicator

### Login Screen
- Email and password fields
- Form validation
- Social login options
- "Forgot Password" functionality

### Signup Screen
- Complete registration form
- Terms and conditions checkbox
- Password confirmation
- Social signup options

### Home Screen
- Personalized welcome message
- Horizontal scrolling categories
- Featured products carousel
- Search bar with filter button
- Add to cart from product cards
- Bottom navigation integration

### Products Screen
- Grid/List view toggle in app bar
- Real-time search functionality
- Category filtering with chips
- Product details navigation
- Add to cart from both grid and list views
- Filter bottom sheet (placeholder)

### Product Details Screen
- Hero image with circular design
- Comprehensive product information
- Tabbed interface (Description, Reviews, Seller Info)
- Quantity selector for cart
- Add to cart with immediate feedback
- Related products carousel

### Shopping Cart Screen
- Empty cart state with call-to-action
- Cart items with quantity controls
- Real-time price calculations
- Remove items with confirmation
- Order summary with shipping costs
- Checkout button with total amount

### Checkout Screen
- Complete order summary
- Delivery address form with validation
- Payment method selection
- Order notes (optional)
- Processing animation
- Success confirmation with order number

### Profile Screen
- Curved header with brand colors
- User statistics cards (Orders, Wishlist, Reviews)
- Comprehensive menu system
- Settings and preferences
- Logout with confirmation dialog

### Wishlist Screen
- Add/remove products from wishlist
- Product cards with full details
- Persistent storage with Firebase
- Empty wishlist state with call-to-action

### Admin Panel
- Product management (CRUD operations)
- User management and role assignment
- Data seeding for sample products
- Real-time statistics dashboard
- Secure admin-only access

### Order History
- Complete order tracking
- Order status and details
- Order summary with items and totals
- Navigation to order details

### Product Reviews
- Submit product reviews with ratings
- Display average ratings and review count
- Review history and management
- Firebase-powered review system

## Technology Stack ✅ (Complete Implementation)

- **Framework**: Flutter 3.8.1+
- **Language**: Dart
- **State Management**: Provider ✅ (Fully implemented with CartProvider & AuthProvider)
- **Navigation**: Flutter Navigation 2.0 ✅ (Complete routing system)
- **Backend**: Firebase ✅ (Authentication, Firestore, Storage)
- **Local Storage**: Hive ✅ (Offline data persistence)
- **UI Components**: Custom Material Design 3 ✅ (Comprehensive widget library)
- **Architecture**: Clean Architecture ✅ (Feature-based modular structure)

## Key Dependencies

```yaml
dependencies:
  flutter: sdk: flutter

  # State Management & Navigation
  provider: ^6.1.1          # Global state management
  go_router: ^14.2.7        # Advanced navigation

  # Firebase Backend
  firebase_core: ^2.24.2    # Firebase core functionality
  firebase_auth: ^4.17.9    # User authentication
  cloud_firestore: ^4.15.9  # Real-time database
  firebase_storage: ^11.7.7 # File storage

  # Local Storage
  hive: ^2.2.3             # Local database
  hive_flutter: ^1.1.0     # Flutter integration

  # UI & Utilities
  cached_network_image: ^3.3.1  # Image caching & optimization
  flutter_rating_bar: ^4.0.1    # Interactive rating components
  intl: ^0.19.0             # Internationalization & formatting
  image_picker: ^1.2.0      # Image selection and camera
```

## Development Guidelines

### Code Style
- Follow Flutter/Dart conventions
- Use meaningful variable and function names
- Add comments for complex logic
- Keep functions small and focused

### Widget Structure
- Use `StatelessWidget` when possible
- Implement proper state management
- Dispose controllers in `dispose()` method
- Handle widget lifecycle properly

### File Naming
- Use snake_case for file names
- Prefix private classes with underscore
- Group related functionality in folders

### Testing
- Write unit tests for business logic
- Test widget interactions
- Maintain good test coverage

## Common Commands

```bash
# Get dependencies
flutter pub get

# Run the app
flutter run

# Build for release
flutter build apk

# Run tests
flutter test

# Analyze code
flutter analyze

# Format code
dart format .

# Clean build
flutter clean
```

## File Organization

### Core Files
- `main.dart` - App entry point with Provider setup
- `core/theme/app_theme.dart` - Complete Material Design 3 theme
- `core/constants/app_constants.dart` - App-wide constants and spacing
- `core/routing/app_router.dart` - Complete navigation system

### Models & Providers
- `shared/models/product.dart` - Product data model
- `shared/providers/cart_provider.dart` - Global cart state management

### Widgets (Reusable Components)
- `shared/widgets/custom_button.dart` - Reusable button component
- `shared/widgets/custom_text_field.dart` - Text input component
- `shared/widgets/social_login_button.dart` - Social authentication buttons
- `shared/widgets/search_bar_field.dart` - Search with filter functionality
- `shared/widgets/category_chip.dart` - Category selection chips
- `shared/widgets/product_card.dart` - Product display with dual modes

### Core Services
- `core/firebase/firebase_config.dart` - Firebase configuration and initialization
- `core/firebase/firebase_secure_config.dart` - Secure Firebase credentials (gitignored)
- `core/services/auth_service.dart` - Firebase authentication service
- `core/services/database_service.dart` - Firestore database operations
- `core/services/storage_service.dart` - Firebase Storage operations
- `core/services/hive_service.dart` - Local storage with Hive

### Feature Screens
- `features/splash/splash_screen.dart` - Animated welcome screen
- `features/auth/login_screen.dart` - User authentication with Firebase
- `features/auth/signup_screen.dart` - User registration with Firebase
- `features/home/home_screen.dart` - Home with categories and products
- `features/products/products_screen.dart` - Product catalog with search
- `features/products/product_details_screen.dart` - Comprehensive product details
- `features/cart/cart_screen.dart` - Shopping cart management
- `features/cart/checkout_screen.dart` - Complete checkout flow
- `features/profile/profile_screen.dart` - User profile and settings
- `features/profile/personal_info_screen.dart` - Personal information management
- `features/profile/wishlist_screen.dart` - Wishlist with Firebase persistence
- `features/profile/about_screen.dart` - App information and about page
- `features/orders/order_history_screen.dart` - Order history and tracking
- `features/orders/order_details_screen.dart` - Detailed order information
- `features/reviews/review_submission_screen.dart` - Product review submission
- `features/admin/screens/admin_main_screen.dart` - Admin dashboard
- `features/admin/screens/admin_products_screen.dart` - Product management
- `features/admin/screens/data_seeding_screen.dart` - Data seeding and management

## Development Roadmap ✅ (Updated)

### Phase 1: Foundation ✅ COMPLETE
- [x] Project setup and structure
- [x] Theme system with Material Design 3
- [x] Authentication UI (Login/Signup)
- [x] Navigation system with routing

### Phase 2: Core E-commerce Features ✅ COMPLETE
- [x] Home screen with categories and featured products
- [x] Product catalog with grid/list view toggle
- [x] Smart search and category filtering
- [x] Product details page with comprehensive information
- [x] Shopping cart with full functionality
- [x] Complete checkout flow with validation
- [x] User profile with stats and settings
- [x] Add to cart from product listings
- [x] Global state management with Provider
- [x] Advanced navigation system

### Phase 3: Advanced Features & Backend Integration ✅ COMPLETE
- [x] Firebase authentication and user management
- [x] Cloud Firestore for real-time database
- [x] Firebase Storage for image management
- [x] Local data persistence with Hive
- [x] Admin panel with user and product management
- [x] Wishlist system with persistent storage
- [x] Product review and rating system
- [x] Order management and tracking
- [x] Role-based access control (Admin/User)
- [x] Secure configuration with environment variables

### Phase 4: Production & Advanced Features (Future)
- [ ] Payment gateway integration (Flutterwave/paystack/Stripe)
- [ ] Push notifications for order updates
- [ ] Advanced analytics and user behavior tracking
- [ ] Multi-language support (i18n)
- [ ] Offline-first architecture improvements
- [ ] Advanced animations and micro-interactions
- [ ] Performance optimization and caching
- [ ] Real-time chat support
- [ ] Social media integration

## Contributing

1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/amazing-feature`)
3. **Commit your changes** (`git commit -m 'Add amazing feature'`)
4. **Push to the branch** (`git push origin feature/amazing-feature`)
5. **Open a Pull Request**

### Commit Message Convention
- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation update
- `style:` Code formatting
- `refactor:` Code refactoring
- `test:` Adding tests

## Troubleshooting

### Common Issues

1. **Dependencies not found**
   ```bash
   flutter clean
   flutter pub get
   ```

2. **Build errors**
   ```bash
   flutter analyze
   flutter doctor
   ```

3. **Hot reload not working**
   - Save all files
   - Check for syntax errors
   - Restart the app if needed

## Support

- **Team Members**: Gideon Uduaghan, Emmanuel Olowu, Azih Emmanuel, Adedokun Taofeek and Obi Emmanuel
- **Repository**: [Baby-Shop-Hub](https://github.com/zeddyemy/Baby-Shop-Hub)
- **Issues**: Use GitHub Issues for bug reports and feature requests

## License

This project is proprietary and confidential. All rights reserved.

---


*Built by the BabyShopHub Team at Aptech, Nigeria*
