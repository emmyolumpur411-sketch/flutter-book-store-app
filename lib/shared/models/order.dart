import 'package:flutter/material.dart';
import 'product.dart';

enum OrderStatus {
  pending('Pending', Colors.orange, Icons.schedule),
  processing('Processing', Colors.blue, Icons.sync),
  shipped('Shipped', Colors.purple, Icons.local_shipping),
  delivered('Delivered', Colors.green, Icons.check_circle),
  cancelled('Cancelled', Colors.red, Icons.cancel);

  final String displayName;
  final Color color;
  final IconData icon;

  const OrderStatus(this.displayName, this.color, this.icon);
}

class OrderItem {
  final Product product;
  final int quantity;
  final double price; // Price at time of purchase

  const OrderItem({
    required this.product,
    required this.quantity,
    required this.price,
  });

  double get totalPrice => price * quantity;

  Map<String, dynamic> toJson() {
    return {'productId': product.id, 'quantity': quantity, 'price': price};
  }

  factory OrderItem.fromJson(Map<String, dynamic> json, Product product) {
    return OrderItem(
      product: product,
      quantity: json['quantity'] as int,
      price: json['price'] as double,
    );
  }
}

class Order {
  final String id;
  final DateTime orderDate;
  final List<OrderItem> items;
  final double subtotal;
  final double shipping;
  final double tax;
  final double total;
  final OrderStatus status;
  final String shippingAddress;
  final String paymentMethod;
  final DateTime? estimatedDelivery;
  final DateTime? actualDelivery;

  const Order({
    required this.id,
    required this.orderDate,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.tax,
    required this.total,
    required this.status,
    required this.shippingAddress,
    required this.paymentMethod,
    this.estimatedDelivery,
    this.actualDelivery,
  });

  Duration? get estimatedDeliveryTime {
    if (estimatedDelivery == null) return null;
    return estimatedDelivery!.difference(DateTime.now());
  }

  bool get isDelivered => status == OrderStatus.delivered;
  bool get isShipped => status == OrderStatus.shipped;
  bool get canBeCancelled =>
      status == OrderStatus.pending || status == OrderStatus.processing;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderDate': orderDate.toIso8601String(),
      'items': items.map((item) => item.toJson()).toList(),
      'subtotal': subtotal,
      'shipping': shipping,
      'tax': tax,
      'total': total,
      'status': status.name,
      'shippingAddress': shippingAddress,
      'paymentMethod': paymentMethod,
      'estimatedDelivery': estimatedDelivery?.toIso8601String(),
      'actualDelivery': actualDelivery?.toIso8601String(),
    };
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      orderDate: DateTime.parse(json['orderDate'] as String),
      items: [], // Will be populated separately
      subtotal: json['subtotal'] as double,
      shipping: json['shipping'] as double,
      tax: json['tax'] as double,
      total: json['total'] as double,
      status: OrderStatus.values.firstWhere(
        (status) => status.name == json['status'],
        orElse: () => OrderStatus.pending,
      ),
      shippingAddress: json['shippingAddress'] as String,
      paymentMethod: json['paymentMethod'] as String,
      estimatedDelivery: json['estimatedDelivery'] != null
          ? DateTime.parse(json['estimatedDelivery'] as String)
          : null,
      actualDelivery: json['actualDelivery'] != null
          ? DateTime.parse(json['actualDelivery'] as String)
          : null,
    );
  }
}
