import 'package:flutter/material.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/auth/signup_screen.dart';
import '../../features/shell/main_shell.dart';
import '../../features/products/products_screen.dart';
import '../../features/products/book_details_screen.dart';
import '../../features/cart/cart_screen.dart';
import '../../features/cart/checkout_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/orders/order_history_screen.dart';
import '../../features/reviews/review_submission_screen.dart';
import '../../features/admin/screens/admin_main_screen.dart';
import '../../features/admin/screens/admin_products_screen.dart';
import '../../features/admin/screens/data_seeding_screen.dart';
import '../../features/profile/personal_info_screen.dart';
import '../../features/profile/wishlist_screen.dart';
import '../../features/profile/about_screen.dart';
import '../../shared/models/product.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String products = '/products';
  static const String productDetails = '/product-details';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String profile = '/profile';
  static const String orders = '/orders';
  static const String writeReview = '/write-review';
  static const String adminMain = '/admin';
  static const String adminProducts = '/admin/products';
  static const String adminOrders = '/admin/orders';
  static const String adminUsers = '/admin/users';
  static const String dataSeed = '/admin/seed';
  static const String personalInfo = '/personal-info';
  static const String wishlist = '/wishlist';
  static const String about = '/about';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );

      case login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );

      case signup:
        return MaterialPageRoute(
          builder: (_) => const SignupScreen(),
          settings: settings,
        );

      case home:
        return MaterialPageRoute(
          builder: (_) => const MainShell(),
          settings: settings,
        );

      case products:
        return MaterialPageRoute(
          builder: (_) => const ProductsScreen(),
          settings: settings,
        );

      case productDetails:
        final product = settings.arguments as Product;
        return MaterialPageRoute(
          builder: (_) => BookDetailsScreen(book: product),
          settings: settings,
        );

      case cart:
        return MaterialPageRoute(
          builder: (_) => const CartScreen(),
          settings: settings,
        );

      case checkout:
        return MaterialPageRoute(
          builder: (_) => const CheckoutScreen(),
          settings: settings,
        );

      case profile:
        return MaterialPageRoute(
          builder: (_) => const ProfileScreen(),
          settings: settings,
        );

      case orders:
        return MaterialPageRoute(
          builder: (_) => const OrderHistoryScreen(),
          settings: settings,
        );

      case writeReview:
        final product = settings.arguments as Product;
        return MaterialPageRoute(
          builder: (_) => ReviewSubmissionScreen(product: product),
          settings: settings,
        );

      case adminMain:
        return MaterialPageRoute(
          builder: (_) => const AdminMainScreen(),
          settings: settings,
        );

      case adminProducts:
        return MaterialPageRoute(
          builder: (_) => const AdminProductsScreen(),
          settings: settings,
        );

      case adminOrders:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Admin Orders - Coming Soon')),
          ),
          settings: settings,
        );

      case adminUsers:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Admin Users - Coming Soon')),
          ),
          settings: settings,
        );

      case dataSeed:
        return MaterialPageRoute(
          builder: (_) => const DataSeedingScreen(),
          settings: settings,
        );

      case personalInfo:
        return MaterialPageRoute(
          builder: (_) => const PersonalInfoScreen(),
          settings: settings,
        );

      case wishlist:
        return MaterialPageRoute(
          builder: (_) => const WishlistScreen(),
          settings: settings,
        );

      case about:
        return MaterialPageRoute(
          builder: (_) => const AboutScreen(),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Page not found'))),
          settings: settings,
        );
    }
  }
}
