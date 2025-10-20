import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../shared/models/product.dart';

class DataSeedingService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Seed products data
  Future<void> seedProducts() async {
    try {
      // Check if products already exist
      final snapshot = await _firestore.collection('products').limit(1).get();
      if (snapshot.docs.isNotEmpty) {
        debugPrint('Products already exist in Firestore, skipping seeding');
        return;
      }

      debugPrint('Starting product seeding...');

      final products = _getSampleProducts();

      final batch = _firestore.batch();

      for (final product in products) {
        final docRef = _firestore.collection('products').doc(product.id);
        batch.set(docRef, product.toJson());
      }

      await batch.commit();
      debugPrint('Successfully seeded ${products.length} products');
    } catch (e) {
      debugPrint('Error seeding products: $e');
      rethrow;
    }
  }

  // Seed categories data
  Future<void> seedCategories() async {
    try {
      final categories = [
        {
          'id': 'fiction',
          'name': 'Fiction',
          'description':
              'Engaging stories and narratives that captivate the imagination',
          'imageUrl':
              'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=400',
          'productCount': 0,
        },
        {
          'id': 'fantasy',
          'name': 'Fantasy',
          'description':
              'Magical worlds, mythical creatures, and epic adventures',
          'imageUrl':
              'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
          'productCount': 0,
        },
        {
          'id': 'science-fiction',
          'name': 'Science Fiction',
          'description':
              'Futuristic worlds, advanced technology, and speculative fiction',
          'imageUrl':
              'https://images.unsplash.com/photo-1446776653964-20c1d3a81b06?w=400',
          'productCount': 0,
        },
        {
          'id': 'mystery',
          'name': 'Mystery',
          'description':
              'Thrilling whodunits, detective stories, and suspenseful tales',
          'imageUrl':
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
          'productCount': 0,
        },
        {
          'id': 'romance',
          'name': 'Romance',
          'description': 'Love stories, relationships, and emotional journeys',
          'imageUrl':
              'https://images.unsplash.com/photo-1518895949257-7621c3c786d7?w=400',
          'productCount': 0,
        },
        {
          'id': 'non-fiction',
          'name': 'Non-Fiction',
          'description': 'Real stories, biographies, and educational content',
          'imageUrl':
              'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=400',
          'productCount': 0,
        },
        {
          'id': 'memoir',
          'name': 'Memoir',
          'description':
              'Personal stories, autobiographies, and life experiences',
          'imageUrl':
              'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=400',
          'productCount': 0,
        },
        {
          'id': 'self-help',
          'name': 'Self-Help',
          'description':
              'Personal development, motivation, and life improvement',
          'imageUrl':
              'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=400',
          'productCount': 0,
        },
      ];

      final batch = _firestore.batch();

      for (final category in categories) {
        final docRef = _firestore
            .collection('categories')
            .doc(category['id'] as String);
        batch.set(docRef, category);
      }

      await batch.commit();
      debugPrint('Successfully seeded ${categories.length} categories');
    } catch (e) {
      debugPrint('Error seeding categories: $e');
      rethrow;
    }
  }

  // Run all seeding operations
  Future<void> seedAllData() async {
    try {
      debugPrint('Starting data seeding...');

      await seedCategories();
      await seedProducts();

      debugPrint('Data seeding completed successfully');
    } catch (e) {
      debugPrint('Error during data seeding: $e');
      rethrow;
    }
  }

  // Clear all data (for development/testing)
  Future<void> clearAllData() async {
    try {
      debugPrint('Clearing all data...');

      // Delete all products
      final productsSnapshot = await _firestore.collection('products').get();
      final productsBatch = _firestore.batch();
      for (final doc in productsSnapshot.docs) {
        productsBatch.delete(doc.reference);
      }
      await productsBatch.commit();

      // Delete all categories
      final categoriesSnapshot = await _firestore
          .collection('categories')
          .get();
      final categoriesBatch = _firestore.batch();
      for (final doc in categoriesSnapshot.docs) {
        categoriesBatch.delete(doc.reference);
      }
      await categoriesBatch.commit();

      debugPrint('All data cleared successfully');
    } catch (e) {
      debugPrint('Error clearing data: $e');
      rethrow;
    }
  }

  // Generate sample products
  List<Product> _getSampleProducts() {
    final now = DateTime.now();

    return [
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
        createdAt: now,
        updatedAt: now,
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
        createdAt: now,
        updatedAt: now,
      ),
      Product(
        id: 'b3',
        title: '1984',
        author: 'George Orwell',
        description:
            'A dystopian social science fiction novel about totalitarian control and surveillance.',
        price: 16000.00,
        rating: 4.6,
        ratingCount: 2800,
        coverImageUrl: 'https://picsum.photos/200/300?random=3',
        genre: 'Science Fiction',
        publisher: 'Secker & Warburg',
        releaseDate: DateTime(1949, 6, 8),
        popularityRating: 92.0,
        createdAt: now,
        updatedAt: now,
      ),
      Product(
        id: 'b4',
        title: 'Pride and Prejudice',
        author: 'Jane Austen',
        description:
            'A romantic novel about manners, upbringing, morality, education, and marriage in early 19th-century England.',
        price: 14000.00,
        rating: 4.5,
        ratingCount: 2100,
        coverImageUrl: 'https://picsum.photos/200/300?random=4',
        genre: 'Romance',
        publisher: 'T. Egerton',
        releaseDate: DateTime(1813, 1, 28),
        popularityRating: 88.0,
        createdAt: now,
        updatedAt: now,
      ),
      Product(
        id: 'b5',
        title: 'The Catcher in the Rye',
        author: 'J.D. Salinger',
        description:
            'A controversial novel about teenage rebellion and alienation, narrated by the iconic Holden Caulfield.',
        price: 17000.00,
        rating: 4.4,
        ratingCount: 1950,
        coverImageUrl: 'https://picsum.photos/200/300?random=5',
        genre: 'Fiction',
        publisher: 'Little, Brown and Company',
        releaseDate: DateTime(1951, 7, 16),
        popularityRating: 85.0,
        createdAt: now,
        updatedAt: now,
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
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }
}
