import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/models/product.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  // Mock wishlist data - in a real app, this would come from the database
  final List<Product> _wishlistItems = [
    Product(
      id: 'b1',
      title: 'The Great Gatsby',
      author: 'F. Scott Fitzgerald',
      description:
          'A classic American novel set in the Jazz Age, exploring themes of decadence, idealism, and the American Dream.',
      price: 15000.00,
      rating: 4.7,
      ratingCount: 2450,
      coverImageUrl: 'https://picsum.photos/200/300?random=1',
      genre: 'Fiction',
      publisher: 'Scribner',
      releaseDate: DateTime(1925, 4, 10),
      popularityRating: 95.0,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Product(
      id: 'b2',
      title: 'To Kill a Mockingbird',
      author: 'Harper Lee',
      description:
          'A gripping tale of racial injustice and childhood innocence in the American South.',
      price: 18000.00,
      rating: 4.8,
      ratingCount: 3200,
      coverImageUrl: 'https://picsum.photos/200/300?random=2',
      genre: 'Fiction',
      publisher: 'J.B. Lippincott & Co.',
      releaseDate: DateTime(1960, 7, 11),
      popularityRating: 98.0,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
    Product(
      id: 'b6',
      title: 'The Lord of the Rings',
      author: 'J.R.R. Tolkien',
      description:
          'An epic high fantasy trilogy about the quest to destroy a powerful ring and defeat an ancient evil.',
      price: 25000.00,
      rating: 4.9,
      ratingCount: 4100,
      coverImageUrl: 'https://picsum.photos/200/300?random=6',
      genre: 'Fantasy',
      publisher: 'Allen & Unwin',
      releaseDate: DateTime(1954, 7, 29),
      popularityRating: 99.0,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    ),
  ];

  void _removeFromWishlist(String productId) {
    setState(() {
      _wishlistItems.removeWhere((item) => item.id == productId);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Removed from wishlist'),
        backgroundColor: AppTheme.accentWarm,
      ),
    );
  }

  void _addToCart(Product product) {
    // TODO: Implement add to cart functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${product.title} to cart'),
        backgroundColor: AppTheme.primaryBlue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppTheme.primaryBlue,
        title: const Text('My Wishlist', style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: _wishlistItems.isEmpty
            ? _buildEmptyWishlist()
            : _buildWishlistContent(),
      ),
    );
  }

  Widget _buildEmptyWishlist() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.favorite_border, size: 80, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            'Your wishlist is empty',
            style: TextStyle(fontSize: 18, color: AppTheme.textSecondary),
          ),
          const SizedBox(height: 8),
          Text(
            'Start adding items you love!',
            style: TextStyle(color: Colors.grey.shade500),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/home');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryBlue,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
            ),
            child: const Text(
              'Start Shopping',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWishlistContent() {
    return Column(
      children: [
        // Header with item count
        Container(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          color: Colors.white,
          child: Row(
            children: [
              Text(
                '${_wishlistItems.length} item${_wishlistItems.length == 1 ? '' : 's'} in wishlist',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        // Wishlist Items
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(AppConstants.paddingLarge),
            itemCount: _wishlistItems.length,
            itemBuilder: (context, index) {
              final product = _wishlistItems[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Product Image
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            product.imageUrls.isNotEmpty
                                ? product.imageUrls[0]
                                : 'https://via.placeholder.com/100x100?text=No+Image',
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 80,
                                height: 80,
                                color: Colors.grey.shade200,
                                child: const Icon(
                                  Icons.image_not_supported,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(width: 16),

                        // Product Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                product.genre,
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'NGN ${product.price.toStringAsFixed(2)}',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.primaryBlue,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                product.inStock
                                    ? '${product.stockQuantity} in stock'
                                    : 'Out of stock',
                                style: TextStyle(
                                  color: product.inStock
                                      ? Colors.green
                                      : Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Action Buttons
                        Column(
                          children: [
                            IconButton(
                              onPressed: () => _removeFromWishlist(product.id),
                              icon: const Icon(
                                Icons.favorite,
                                color: Colors.red,
                              ),
                              tooltip: 'Remove from wishlist',
                            ),
                            if (product.inStock)
                              SizedBox(
                                width: 100,
                                child: ElevatedButton(
                                  onPressed: () => _addToCart(product),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.primaryBlue,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 6,
                                    ),
                                    textStyle: const TextStyle(fontSize: 11),
                                    minimumSize: const Size(80, 32),
                                  ),
                                  child: const Text(
                                    'Add to Cart',
                                    style: TextStyle(color: Colors.white),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
