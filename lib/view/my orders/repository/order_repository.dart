import 'package:e_commerce/view/my%20orders/model/order.dart';

class OrderRepository {
  List<Order> getOrders() {
    return [
      Order(
        OrderNumber: '1235',
        itemCount: 2,
        totalAmount: 2545.6,
        status: OrderStatus.active,
        imageUrl: 'assets/images/shoe.jpg',
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Order(
        OrderNumber: '23432',
        itemCount: 2,

        totalAmount: 555553,
        status: OrderStatus.completed,
        imageUrl: 'assets/images/shoe.jpg',
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Order(
        OrderNumber: ' 45342',
        itemCount: 2,
        totalAmount: 234324,
        status: OrderStatus.active,
        imageUrl: 'assets/images/shoe2.jpg',
        orderDate: DateTime.now().subtract(const Duration(hours: 4)),
      ),
      Order(
        OrderNumber: '5435345',
        itemCount: 2,
        totalAmount: 34343,
        status: OrderStatus.cancelled,
        imageUrl: 'assets/images/shoe2.jpg',
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Order(
        OrderNumber: '3234',
        itemCount: 2,
        totalAmount: 44354,
        status: OrderStatus.completed,
        imageUrl: 'assets/images/shoe.jpg',
        orderDate: DateTime.now().subtract(const Duration(hours: 1)),
      ),
      Order(
        OrderNumber: '35232',
        itemCount: 2,
        totalAmount: 2545.6,
        status: OrderStatus.active,
        imageUrl: 'assets/images/shoe.jpg',
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
      ),
    ];
  }

  List<Order> getOrderByStatus(OrderStatus status) {
    return getOrders().where((order) => order.status == status).toList();
  }
}
