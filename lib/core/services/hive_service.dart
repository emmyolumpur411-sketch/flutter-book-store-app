import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter/foundation.dart';

import '../../shared/models/product.dart';

class HiveService {
  static const String _productsBox = 'products';
  static const String _cartBox = 'cart';
  static const String _userBox = 'user';
  static const String _settingsBox = 'settings';

  // Initialize Hive
  static Future<void> initializeHive() async {
    try {
      await Hive.initFlutter();
      _registerAdapters();
      await _openBoxes();
      debugPrint('Hive initialized successfully');
    } catch (e) {
      debugPrint('Hive initialization failed: $e');
    }
  }

  // Register Hive type adapters
  static void _registerAdapters() {
    // Note: We'll use built-in types for now to avoid code generation
    // In production, you might want to use Hive code generation for better performance
  }

  // Open all required boxes
  static Future<void> _openBoxes() async {
    try {
      await Hive.openBox(_productsBox);
      await Hive.openBox(_cartBox);
      await Hive.openBox(_userBox);
      await Hive.openBox(_settingsBox);
      debugPrint('All Hive boxes opened successfully');
    } catch (e) {
      debugPrint('Error opening Hive boxes: $e');
    }
  }

  // Products cache operations
  static Future<void> cacheProducts(List<Product> products) async {
    final box = Hive.box(_productsBox);
    final productsMap = {
      for (var product in products) product.id: product.toJson(),
    };
    await box.putAll(productsMap);
    debugPrint('Products cached: ${products.length}');
  }

  static List<Product> getCachedProducts() {
    final box = Hive.box(_productsBox);
    final products = <Product>[];

    for (final key in box.keys) {
      final data = box.get(key);
      if (data != null) {
        try {
          products.add(Product.fromJson(data));
        } catch (e) {
          debugPrint('Error parsing cached product $key: $e');
        }
      }
    }

    return products;
  }

  static Future<void> clearProductsCache() async {
    final box = Hive.box(_productsBox);
    await box.clear();
    debugPrint('Products cache cleared');
  }

  // User preferences
  static Future<void> setUserPreference(String key, dynamic value) async {
    final box = Hive.box(_userBox);
    await box.put(key, value);
  }

  static dynamic getUserPreference(String key, {dynamic defaultValue}) {
    final box = Hive.box(_userBox);
    return box.get(key, defaultValue: defaultValue);
  }

  static Future<void> clearUserPreferences() async {
    final box = Hive.box(_userBox);
    await box.clear();
  }

  // App settings
  static Future<void> setAppSetting(String key, dynamic value) async {
    final box = Hive.box(_settingsBox);
    await box.put(key, value);
  }

  static dynamic getAppSetting(String key, {dynamic defaultValue}) {
    final box = Hive.box(_settingsBox);
    return box.get(key, defaultValue: defaultValue);
  }

  // Cart operations (local backup)
  static Future<void> cacheCartItems(
    String userId,
    List<Map<String, dynamic>> items,
  ) async {
    final box = Hive.box(_cartBox);
    final cartKey = 'cart_$userId';
    await box.put(cartKey, items);
    debugPrint('Cart cached for user $userId: ${items.length} items');
  }

  static List<Map<String, dynamic>> getCachedCartItems(String userId) {
    final box = Hive.box(_cartBox);
    final cartKey = 'cart_$userId';
    final itemsData = box.get(cartKey) as List<dynamic>? ?? [];

    return itemsData
        .map((itemData) {
          try {
            return itemData as Map<String, dynamic>;
          } catch (e) {
            debugPrint('Error parsing cached cart item: $e');
            return null;
          }
        })
        .whereType<Map<String, dynamic>>()
        .toList();
  }

  static Future<void> clearCachedCart(String userId) async {
    final box = Hive.box(_cartBox);
    final cartKey = 'cart_$userId';
    await box.delete(cartKey);
    debugPrint('Cart cache cleared for user $userId');
  }

  // Offline queue for actions that need sync
  static const String _offlineQueueBox = 'offline_queue';

  static Future<void> addToOfflineQueue(
    String action,
    Map<String, dynamic> data,
  ) async {
    try {
      final box = await Hive.openBox(_offlineQueueBox);
      final queue = box.get('queue', defaultValue: <Map<String, dynamic>>[]);
      queue.add({
        'action': action,
        'data': data,
        'timestamp': DateTime.now().toIso8601String(),
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
      });
      await box.put('queue', queue);
      debugPrint('Added to offline queue: $action');
    } catch (e) {
      debugPrint('Error adding to offline queue: $e');
    }
  }

  static Future<List<Map<String, dynamic>>> getOfflineQueue() async {
    try {
      final box = await Hive.openBox(_offlineQueueBox);
      return box.get('queue', defaultValue: <Map<String, dynamic>>[]);
    } catch (e) {
      debugPrint('Error getting offline queue: $e');
      return [];
    }
  }

  static Future<void> clearOfflineQueue() async {
    try {
      final box = await Hive.openBox(_offlineQueueBox);
      await box.put('queue', <Map<String, dynamic>>[]);
      debugPrint('Offline queue cleared');
    } catch (e) {
      debugPrint('Error clearing offline queue: $e');
    }
  }

  static Future<void> removeFromOfflineQueue(String queueItemId) async {
    try {
      final box = await Hive.openBox(_offlineQueueBox);
      final queue = box.get('queue', defaultValue: <Map<String, dynamic>>[]);
      queue.removeWhere((item) => item['id'] == queueItemId);
      await box.put('queue', queue);
      debugPrint('Removed from offline queue: $queueItemId');
    } catch (e) {
      debugPrint('Error removing from offline queue: $e');
    }
  }

  // Utility methods
  static Future<void> clearAllData() async {
    await Hive.box(_productsBox).clear();
    await Hive.box(_cartBox).clear();
    await Hive.box(_userBox).clear();
    await Hive.box(_settingsBox).clear();
    debugPrint('All cached data cleared');
  }

  static Future<Map<String, int>> getCacheStats() async {
    return {
      'products': Hive.box(_productsBox).length,
      'cartItems': Hive.box(_cartBox).length,
      'userPrefs': Hive.box(_userBox).length,
      'settings': Hive.box(_settingsBox).length,
    };
  }

  // Close all boxes (usually called when app is terminated)
  static Future<void> closeAllBoxes() async {
    await Hive.close();
    debugPrint('All Hive boxes closed');
  }
}
