import 'product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get totalPrice => product.price * quantity;

  CartItem copyWith({Product? product, int? quantity}) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }

  // Convert to JSON for API/storage
  Map<String, dynamic> toJson() {
    return {
      'productId': product.id,
      'quantity': quantity,
      'price': product.price, // Store price at time of adding to cart
    };
  }

  // Create from JSON (requires product lookup)
  factory CartItem.fromJson(Map<String, dynamic> json, Product product) {
    return CartItem(product: product, quantity: json['quantity'] as int);
  }
}
