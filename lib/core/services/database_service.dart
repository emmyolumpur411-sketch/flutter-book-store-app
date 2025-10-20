import 'package:cloud_firestore/cloud_firestore.dart' as firestore;
import 'package:flutter/foundation.dart';

import '../../shared/models/product.dart';
import '../../shared/models/order.dart' as models;
import '../../shared/models/review.dart';
import '../../shared/models/cart_item.dart';
import '../../shared/models/user.dart';

class DatabaseService {
  final firestore.FirebaseFirestore _firestore =
      firestore.FirebaseFirestore.instance;

  // Products Collection
  Future<List<Product>> getProducts() async {
    try {
      final snapshot = await _firestore.collection('products').get();
      return snapshot.docs.map((doc) => Product.fromJson(doc.data())).toList();
    } catch (e) {
      debugPrint('Error getting products: $e');
      rethrow;
    }
  }

  Future<Product?> getProduct(String productId) async {
    try {
      final doc = await _firestore.collection('products').doc(productId).get();
      if (doc.exists) {
        return Product.fromJson(doc.data()!);
      }
      return null;
    } catch (e) {
      debugPrint('Error getting product: $e');
      rethrow;
    }
  }

  // Orders Collection
  Future<List<models.Order>> getUserOrders(String userId) async {
    try {
      final snapshot = await _firestore
          .collection('orders')
          .where('userId', isEqualTo: userId)
          .orderBy('orderDate', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => models.Order.fromJson(doc.data()))
          .toList();
    } catch (e) {
      debugPrint('Error getting user orders: $e');
      rethrow;
    }
  }

  Future<String> createOrder(models.Order order) async {
    try {
      final docRef = await _firestore.collection('orders').add(order.toJson());
      debugPrint('Order created with ID: ${docRef.id}');
      return docRef.id;
    } catch (e) {
      debugPrint('Error creating order: $e');
      rethrow;
    }
  }

  Future<void> updateOrderStatus(
    String orderId,
    models.OrderStatus status,
  ) async {
    try {
      await _firestore.collection('orders').doc(orderId).update({
        'status': status.name,
      });
      debugPrint('Order $orderId status updated to ${status.name}');
    } catch (e) {
      debugPrint('Error updating order status: $e');
      rethrow;
    }
  }

  // Reviews Collection
  Future<List<Review>> getProductReviews(String productId) async {
    try {
      final snapshot = await _firestore
          .collection('reviews')
          .where('productId', isEqualTo: productId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs.map((doc) => Review.fromJson(doc.data())).toList();
    } catch (e) {
      debugPrint('Error getting product reviews: $e');
      rethrow;
    }
  }

  Future<String> createReview(Review review) async {
    try {
      final docRef = await _firestore
          .collection('reviews')
          .add(review.toJson());
      debugPrint('Review created with ID: ${docRef.id}');
      return docRef.id;
    } catch (e) {
      debugPrint('Error creating review: $e');
      rethrow;
    }
  }

  Future<bool> hasUserReviewedProduct(String userId, String productId) async {
    try {
      final snapshot = await _firestore
          .collection('reviews')
          .where('userId', isEqualTo: userId)
          .where('productId', isEqualTo: productId)
          .get();

      return snapshot.docs.isNotEmpty;
    } catch (e) {
      debugPrint('Error checking user review: $e');
      return false;
    }
  }

  // User Profile Collection
  Future<void> createUserProfile(
    String userId,
    String email,
    String? displayName,
    {UserRole role = UserRole.user}
  ) async {
    try {
      final profile = UserProfile(
        userId: userId,
        email: email,
        displayName: displayName,
        role: role,
        createdAt: DateTime.now(),
      );

      await _firestore.collection('users').doc(userId).set(profile.toJson());
      debugPrint('User profile created for: $userId with role: ${role.name}');
    } catch (e) {
      debugPrint('Error creating user profile: $e');
      rethrow;
    }
  }

  Future<UserProfile?> getUserProfile(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      if (doc.exists) {
        return UserProfile.fromJson(doc.data()!);
      }
      return null;
    } catch (e) {
      debugPrint('Error getting user profile: $e');
      return null;
    }
  }

  Future<void> updateUserProfile(
    String userId,
    Map<String, dynamic> updates,
  ) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        ...updates,
        'updatedAt': DateTime.now().toIso8601String(),
      });
      debugPrint('User profile updated for: $userId');
    } catch (e) {
      debugPrint('Error updating user profile: $e');
      rethrow;
    }
  }

  Future<void> setUserRole(String userId, UserRole role) async {
    try {
      await _firestore.collection('users').doc(userId).update({
        'role': role.name,
        'updatedAt': DateTime.now().toIso8601String(),
      });
      debugPrint('User role updated for: $userId to ${role.name}');
    } catch (e) {
      debugPrint('Error updating user role: $e');
      rethrow;
    }
  }

  // Cart operations (stored per user)
  Future<List<CartItem>> getUserCart(String userId) async {
    try {
      final doc = await _firestore.collection('carts').doc(userId).get();
      if (doc.exists) {
        final data = doc.data();
        if (data != null && data['items'] != null) {
          // Note: CartItem.fromJson requires a Product lookup
          // This would need to be implemented with product fetching
          return [];
        }
      }
      return [];
    } catch (e) {
      debugPrint('Error getting user cart: $e');
      return [];
    }
  }

  Future<void> updateUserCart(String userId, List<CartItem> items) async {
    try {
      await _firestore.collection('carts').doc(userId).set({
        'userId': userId,
        'items': items.map((item) => item.toJson()).toList(),
        'updatedAt': DateTime.now().toIso8601String(),
      });
      debugPrint('Cart updated for user: $userId');
    } catch (e) {
      debugPrint('Error updating user cart: $e');
      rethrow;
    }
  }

  Future<void> clearUserCart(String userId) async {
    try {
      await _firestore.collection('carts').doc(userId).delete();
      debugPrint('Cart cleared for user: $userId');
    } catch (e) {
      debugPrint('Error clearing user cart: $e');
      rethrow;
    }
  }

  // Real-time listeners
  Stream<List<Product>> getProductsStream() {
    return _firestore
        .collection('products')
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Product.fromJson(doc.data())).toList(),
        );
  }

  Stream<List<models.Order>> getUserOrdersStream(String userId) {
    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: userId)
        .orderBy('orderDate', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => models.Order.fromJson(doc.data()))
              .toList(),
        );
  }

  Stream<List<Review>> getProductReviewsStream(String productId) {
    return _firestore
        .collection('reviews')
        .where('productId', isEqualTo: productId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) =>
              snapshot.docs.map((doc) => Review.fromJson(doc.data())).toList(),
        );
  }
}
