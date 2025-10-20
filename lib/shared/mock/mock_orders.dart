import '../models/order.dart';
import 'mock_products.dart';

final List<Order> kMockOrders = [
  Order(
    id: 'ORD-2024-001',
    orderDate: DateTime.now().subtract(const Duration(days: 2)),
    items: [
      OrderItem(
        product: kMockProducts[0],
        quantity: 2,
        price: kMockProducts[0].price,
      ),
      OrderItem(
        product: kMockProducts[1],
        quantity: 1,
        price: kMockProducts[1].price,
      ),
    ],
    subtotal: (kMockProducts[0].price * 2) + kMockProducts[1].price,
    shipping: 1500.0,
    tax: 0.0,
    total: (kMockProducts[0].price * 2) + kMockProducts[1].price + 1500.0,
    status: OrderStatus.delivered,
    shippingAddress: '123 Main Street, Lagos, Nigeria',
    paymentMethod: 'Credit Card (**** 4242)',
    estimatedDelivery: DateTime.now().subtract(const Duration(days: 1)),
    actualDelivery: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Order(
    id: 'ORD-2024-002',
    orderDate: DateTime.now().subtract(const Duration(days: 5)),
    items: [
      OrderItem(
        product: kMockProducts[2],
        quantity: 3,
        price: kMockProducts[2].price,
      ),
      OrderItem(
        product: kMockProducts[3],
        quantity: 1,
        price: kMockProducts[3].price,
      ),
    ],
    subtotal: (kMockProducts[2].price * 3) + kMockProducts[3].price,
    shipping: 1500.0,
    tax: 0.0,
    total: (kMockProducts[2].price * 3) + kMockProducts[3].price + 1500.0,
    status: OrderStatus.shipped,
    shippingAddress: '456 Victoria Island, Lagos, Nigeria',
    paymentMethod: 'Cash on Delivery',
    estimatedDelivery: DateTime.now().add(const Duration(days: 1)),
  ),
  Order(
    id: 'ORD-2024-003',
    orderDate: DateTime.now().subtract(const Duration(days: 7)),
    items: [
      OrderItem(
        product: kMockProducts[4],
        quantity: 1,
        price: kMockProducts[4].price,
      ),
      OrderItem(
        product: kMockProducts[5],
        quantity: 2,
        price: kMockProducts[5].price,
      ),
    ],
    subtotal: kMockProducts[4].price + (kMockProducts[5].price * 2),
    shipping: 0.0, // Free shipping over NGN 10,000
    tax: 0.0,
    total: kMockProducts[4].price + (kMockProducts[5].price * 2),
    status: OrderStatus.processing,
    shippingAddress: '789 Lekki Phase 1, Lagos, Nigeria',
    paymentMethod: 'Bank Transfer',
    estimatedDelivery: DateTime.now().add(const Duration(days: 3)),
  ),
  Order(
    id: 'ORD-2024-004',
    orderDate: DateTime.now().subtract(const Duration(days: 10)),
    items: [
      OrderItem(
        product: kMockProducts[4],
        quantity: 4,
        price: kMockProducts[4].price,
      ),
    ],
    subtotal: kMockProducts[4].price * 4,
    shipping: 1500.0,
    tax: 0.0,
    total: (kMockProducts[4].price * 4) + 1500.0,
    status: OrderStatus.pending,
    shippingAddress: '321 Ikoyi, Lagos, Nigeria',
    paymentMethod: 'Credit Card (**** 8888)',
    estimatedDelivery: DateTime.now().add(const Duration(days: 5)),
  ),
  Order(
    id: 'ORD-2024-005',
    orderDate: DateTime.now().subtract(const Duration(days: 14)),
    items: [
      OrderItem(
        product: kMockProducts[5],
        quantity: 1,
        price: kMockProducts[5].price,
      ),
      OrderItem(
        product: kMockProducts[0],
        quantity: 1,
        price: kMockProducts[0].price,
      ),
      OrderItem(
        product: kMockProducts[1],
        quantity: 1,
        price: kMockProducts[1].price,
      ),
    ],
    subtotal:
        kMockProducts[5].price +
        kMockProducts[0].price +
        kMockProducts[1].price,
    shipping: 0.0,
    tax: 0.0,
    total:
        kMockProducts[5].price +
        kMockProducts[0].price +
        kMockProducts[1].price,
    status: OrderStatus.cancelled,
    shippingAddress: '654 Surulere, Lagos, Nigeria',
    paymentMethod: 'Credit Card (**** 5555)',
  ),
];

// Helper functions for order filtering
List<Order> getRecentOrders() {
  final now = DateTime.now();
  final last30Days = now.subtract(const Duration(days: 30));
  return kMockOrders
      .where((order) => order.orderDate.isAfter(last30Days))
      .toList();
}

List<Order> getOrdersByStatus(OrderStatus status) {
  return kMockOrders.where((order) => order.status == status).toList();
}

List<Order> getDeliveredOrders() {
  return getOrdersByStatus(OrderStatus.delivered);
}

List<Order> getPendingOrders() {
  return kMockOrders
      .where(
        (order) =>
            order.status == OrderStatus.pending ||
            order.status == OrderStatus.processing,
      )
      .toList();
}

List<Order> getCancelledOrders() {
  return getOrdersByStatus(OrderStatus.cancelled);
}
