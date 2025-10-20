import 'package:cloud_firestore/cloud_firestore.dart';

/// Book model representing a book product in the bookstore
class Book {
  final String id;
  final String title;
  final String author;
  final String description;
  final double price;
  final double rating;
  final int ratingCount;
  final String coverImageUrl;
  final List<String> imageUrls; // Multiple images support
  final String genre; // e.g., Fiction, Non-Fiction, Mystery, Romance
  final String publisher;
  final DateTime releaseDate;
  final double popularityRating; // For sorting/filtering
  final bool inStock;
  final int stockQuantity;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.price,
    required this.rating,
    required this.ratingCount,
    required this.coverImageUrl,
    this.imageUrls = const [],
    required this.genre,
    required this.publisher,
    required this.releaseDate,
    required this.popularityRating,
    this.inStock = true,
    this.stockQuantity = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  // Convert to JSON for API/storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'description': description,
      'price': price,
      'rating': rating,
      'ratingCount': ratingCount,
      'coverImageUrl': coverImageUrl,
      'imageUrls': imageUrls,
      'genre': genre,
      'publisher': publisher,
      'releaseDate': releaseDate.toIso8601String(),
      'popularityRating': popularityRating,
      'inStock': inStock,
      'stockQuantity': stockQuantity,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  // Create from JSON
  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'Untitled Book',
      author: json['author'] as String? ?? 'Unknown Author',
      description: json['description'] as String? ?? 'No description available',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      ratingCount: json['ratingCount'] as int? ?? 0,
      coverImageUrl: json['coverImageUrl'] as String? ?? '',
      imageUrls: List<String>.from(json['imageUrls'] ?? []),
      genre: json['genre'] as String? ?? 'General',
      publisher: json['publisher'] as String? ?? 'Unknown Publisher',
      releaseDate: _parseDateTime(json['releaseDate']),
      popularityRating: (json['popularityRating'] as num?)?.toDouble() ?? 0.0,
      inStock: json['inStock'] as bool? ?? true,
      stockQuantity: json['stockQuantity'] as int? ?? 0,
      createdAt: _parseDateTime(json['createdAt']),
      updatedAt: _parseDateTime(json['updatedAt']),
    );
  }

  // Helper method to parse DateTime from various formats
  static DateTime _parseDateTime(dynamic dateValue) {
    if (dateValue == null) {
      return DateTime.now();
    }

    // Handle Firestore Timestamp
    if (dateValue is Timestamp) {
      return dateValue.toDate();
    }

    // Handle String format
    if (dateValue is String) {
      return DateTime.parse(dateValue);
    }

    // Handle integer (milliseconds since epoch)
    if (dateValue is int) {
      return DateTime.fromMillisecondsSinceEpoch(dateValue);
    }

    // Fallback
    return DateTime.now();
  }
}

// Alias for backward compatibility - Product is now Book
typedef Product = Book;
