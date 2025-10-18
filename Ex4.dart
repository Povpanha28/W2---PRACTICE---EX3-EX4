enum DeliveryOption { delivery, pickup }

class Shop {
  String name;
  Address location;
  List<Product> product;

  Shop(this.name, this.location, this.product);
}

class Address {
  String _home;
  int _street;
  String _city;

  Address(this._home, this._street, this._city);
}

class Product {
  String name;
  int id;
  num price;
  int quantity;

  Product(this.name, this.id, this.price, this.quantity);
}

class Order {
  DeliveryOption option;
  List<OrderItem> items;
  Address? deliveryAddress;

  Order(this.option, this.items, this.deliveryAddress);

  num calculateTotal() {
    num total = 0;
    for (var item in items) {
      total += item.total;
    }
    return total;
  }

  void chooseDeliveryOption(DeliveryOption option, [Address? address]) {
    if (option == DeliveryOption.delivery) {
      deliveryAddress = address;
    } else {
      deliveryAddress = null;
    }
  }
}

class OrderItem {
  Product product;
  int quantity;

  OrderItem(this.product, this.quantity);

  num get total => product.price * quantity;
}

class Customer {
  String name;
  List<Order> orders;

  Customer(this.name, this.orders);

  void AddOrder(Order order) {
    orders.add(order);
  }
}

void main() {
  // Create some products
  var product1 = Product("Laptop", 1, 1200, 5);
  var product2 = Product("Mouse", 2, 25, 30);
  var product3 = Product("Keyboard", 3, 45, 20);

  // Create a shop
  var shopAddress = Address("Shop 101", 5, "Phnom Penh");
  var shop = Shop("Tech Store", shopAddress, [product1, product2, product3]);

  // Create a customer
  var customer = Customer("Panha", []);

  // Create order items
  var orderItems = [
    OrderItem(product1, 1), // 1 Laptop
    OrderItem(product2, 2), // 2 Mice
  ];

  // Create order (default pickup)
  var order = Order(DeliveryOption.pickup, orderItems, null);

  // Add order to customer
  customer.AddOrder(order);

  // Display total before choosing delivery
  print("Order total (pickup): \$${order.calculateTotal()}");

  // Choose delivery option with address
  var deliveryAddress = Address("Home 12A", 22, "Phnom Penh");
  order.chooseDeliveryOption(DeliveryOption.delivery, deliveryAddress);

  // Show results
  print("Delivery option chosen: ${order.option}");
  print("Delivery address: ${order.deliveryAddress != null ? 'Set' : 'None'}");

  // Show all customer orders
  print("\nCustomer: ${customer.name}");
  for (var i = 0; i < customer.orders.length; i++) {
    var o = customer.orders[i];
    print(
      "Order #${i + 1} - Total: \$${o.calculateTotal()} | Option: ${o.option}",
    );
  }
}
