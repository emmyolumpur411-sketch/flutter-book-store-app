import '../models/review.dart';

// Mock users for reviews
const List<String> _mockUserNames = [
  'Sarah Johnson',
  'Michael Chen',
  'Emma Williams',
  'David Brown',
  'Lisa Anderson',
  'James Taylor',
  'Maria Garcia',
  'Robert Wilson',
  'Jennifer Lee',
  'Thomas Davis',
];

const List<String> _mockReviewComments = [
  'Great quality product! My baby loves it. Very durable and worth the price.',
  'Excellent value for money. Fast delivery and exactly as described.',
  'Good quality but delivery was a bit slow. Product itself is excellent.',
  'Perfect for my toddler. Comfortable and well-made.',
  'Highly recommend! Great customer service and fast shipping.',
  'Good product but could be softer. Overall satisfied with purchase.',
  'Amazing quality! Will definitely buy again. Thank you!',
  'Exactly what I needed. Perfect fit and great price.',
  'Very happy with this purchase. Fast delivery and great packaging.',
  'Good product for the price. My baby uses it daily.',
  'Excellent service and product. Would recommend to friends.',
  'Better than expected! High quality material and construction.',
  'Love this! Great for everyday use and easy to clean.',
  'Perfect size and quality. Will purchase again soon.',
  'Very satisfied with the purchase. Fast shipping and great price.',
];

List<Review> get kMockReviews {
  return List.generate(50, (index) {
    final productId =
        'product_${(index % 6) + 1}'; // Distribute across 6 products
    final userName = _mockUserNames[index % _mockUserNames.length];
    final userId = 'user_${index % 10 + 1}';
    final rating = ((index % 5) + 1); // Ratings from 1-5
    final comment = _mockReviewComments[index % _mockReviewComments.length];
    final daysAgo = index % 60; // Reviews from 0-60 days ago
    final createdAt = DateTime.now().subtract(Duration(days: daysAgo));
    final isVerifiedPurchase = index % 3 != 0; // 66% are verified purchases

    return Review(
      id: 'review_${index + 1}',
      productId: productId,
      userName: userName,
      userId: userId,
      rating: rating,
      comment: comment,
      createdAt: createdAt,
      updatedAt: createdAt,
      isVerifiedPurchase: isVerifiedPurchase,
    );
  });
}

// Get reviews for a specific product
List<Review> getReviewsForProduct(String productId) {
  return kMockReviews.where((review) => review.productId == productId).toList()
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt)); // Most recent first
}

// Get reviews by user
List<Review> getReviewsByUser(String userId) {
  return kMockReviews.where((review) => review.userId == userId).toList()
    ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
}

// Calculate average rating for a product
double getAverageRatingForProduct(String productId) {
  final productReviews = getReviewsForProduct(productId);
  if (productReviews.isEmpty) return 0.0;

  final totalRating = productReviews.fold<int>(
    0,
    (sum, review) => sum + review.rating,
  );
  return totalRating / productReviews.length;
}

// Get rating distribution for a product
Map<int, int> getRatingDistributionForProduct(String productId) {
  final productReviews = getReviewsForProduct(productId);
  final distribution = <int, int>{};

  for (int i = 1; i <= 5; i++) {
    distribution[i] = productReviews
        .where((review) => review.rating == i)
        .length;
  }

  return distribution;
}

// Check if a user has already reviewed a product
bool hasUserReviewedProduct(String userId, String productId) {
  return kMockReviews.any(
    (review) => review.userId == userId && review.productId == productId,
  );
}

// Get total review count for a product
int getReviewCountForProduct(String productId) {
  return getReviewsForProduct(productId).length;
}
