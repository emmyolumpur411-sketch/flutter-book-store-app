import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/routing/app_router.dart';
import '../../shared/models/product.dart';
import '../../shared/widgets/search_bar_field.dart';
import '../../shared/widgets/category_chip.dart';
import '../../shared/widgets/product_card.dart';
import '../../shared/providers/cart_provider.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String _selectedCategory = 'All';
  bool _isGridView = true;
  final _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Books'),
        backgroundColor: AppTheme.backgroundColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_isGridView ? Icons.list : Icons.grid_view),
            onPressed: () => setState(() => _isGridView = !_isGridView),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Column(
              children: [
                SearchBarField(
                  controller: _searchController,
                  onChanged: (value) => setState(() {}),
                  onFilter: _showFilterBottomSheet,
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                _buildCategoryChips(),
              ],
            ),
          ),
          Expanded(child: _buildFirebaseProducts()),
        ],
      ),
    );
  }

  Widget _buildFirebaseProducts() {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('products').snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text('Error: ${snapshot.error}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => setState(() {}),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                  child: Column(
                    children: [
                      const Icon(Icons.inventory, size: 64, color: Colors.grey),
                      const SizedBox(height: 16),
                      const Text('No products found'),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/admin/seed'),
                        child: const Text('Seed Sample Data'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        // Convert documents to products and filter
        final allProducts = <Product>[];
        for (final doc in snapshot.data!.docs) {
          try {
            final product = Product.fromJson(
              doc.data() as Map<String, dynamic>,
            );
            allProducts.add(product);
          } catch (e) {
            debugPrint('Error parsing product ${doc.id}: $e');
            // Skip this product and continue with others
          }
        }

        final searchQuery = _searchController.text.toLowerCase();
        final filteredProducts = allProducts.where((product) {
          final matchesSearch =
              searchQuery.isEmpty ||
              product.title.toLowerCase().contains(searchQuery) ||
              product.description.toLowerCase().contains(searchQuery) ||
              product.genre.toLowerCase().contains(searchQuery);

          final matchesCategory =
              _selectedCategory == 'All' || product.genre == _selectedCategory;

          return matchesSearch && matchesCategory;
        }).toList();

        if (filteredProducts.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off, size: 64, color: Colors.grey),
                SizedBox(height: 16),
                Text('No products match your search criteria'),
              ],
            ),
          );
        }

        return _isGridView
            ? _buildGridView(filteredProducts)
            : _buildListView(filteredProducts);
      },
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: [
          'All',
          'Fiction',
          'Fantasy',
          'Science Fiction',
          'Mystery',
          'Romance',
          'Non-Fiction',
          'Memoir',
          'Self-Help',
        ].length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final categories = [
            'All',
            'Fiction',
            'Fantasy',
            'Science Fiction',
            'Mystery',
            'Romance',
            'Non-Fiction',
            'Memoir',
            'Self-Help',
          ];
          final category = categories[index];
          return CategoryChip(
            label: category,
            selected: category == _selectedCategory,
            onTap: () => setState(() => _selectedCategory = category),
          );
        },
      ),
    );
  }

  Widget _buildGridView(List<Product> products) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium,
      ),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.99,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ProductCard(
            product: products[index],
            onTap: () => _navigateToProductDetails(products[index]),
            onAddToCart: () => _addToCart(products[index]),
          );
        },
      ),
    );
  }

  Widget _buildListView(List<Product> products) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductCard(
          product: products[index],
          listMode: true,
          onTap: () => _navigateToProductDetails(products[index]),
          onAddToCart: () => _addToCart(products[index]),
        );
      },
    );
  }

  void _navigateToProductDetails(Product product) {
    Navigator.pushNamed(context, AppRouter.productDetails, arguments: product);
  }

  void _addToCart(Product product) {
    final cartProvider = Provider.of<CartProvider>(context, listen: false);
    cartProvider.addItem(product);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.title} added to cart!'),
        backgroundColor: AppTheme.primaryBlue,
        action: SnackBarAction(
          label: 'View Cart',
          textColor: Colors.white,
          onPressed: () => Navigator.pushNamed(context, '/cart'),
        ),
      ),
    );
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppConstants.paddingLarge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Filters',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text('Price Range'),
            RangeSlider(
              values: const RangeValues(1000, 20000),
              min: 0,
              max: 25000,
              divisions: 25,
              labels: const RangeLabels('NGN 1,000', 'NGN 20,000'),
              onChanged: (values) {},
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.primaryBlue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Apply Filters'),
            ),
          ],
        ),
      ),
    );
  }
}
