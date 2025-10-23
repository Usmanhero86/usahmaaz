class OrderModel {
  final String id;
  final Customer customer;
  final List<OrderItem> items;
  final double totalAmount;
  final ShippingAddress shippingAddress;
  final String shippingStatus;
  final String createdAt;
  final String updatedAt;
  final int version;

  OrderModel({
    required this.id,
    required this.customer,
    required this.items,
    required this.totalAmount,
    required this.shippingAddress,
    required this.shippingStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['_id']?.toString() ?? '',
      customer: Customer.fromJson(json['customerId'] ?? {}),
      items: List<OrderItem>.from(
        (json['items'] ?? []).map((item) => OrderItem.fromJson(item)),
      ),
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      shippingAddress: ShippingAddress.fromJson(json['shippingAddress'] ?? {}),
      shippingStatus: json['shippingStatus']?.toString() ?? '',
      createdAt: json['createdAt']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? '',
      version: (json['__v'] as int?) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'customerId': customer.toJson(),
      'items': items.map((item) => item.toJson()).toList(),
      'totalAmount': totalAmount,
      'shippingAddress': shippingAddress.toJson(),
      'shippingStatus': shippingStatus,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': version,
    };
  }

  // Helper methods
  String get formattedTotalAmount => '\$${totalAmount.toStringAsFixed(2)}';

  String get formattedDate {
    try {
      final date = DateTime.parse(createdAt);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return createdAt;
    }
  }

  bool get isShipped => shippingStatus == 'shipped';
  bool get isPending => shippingStatus == 'pending';
  bool get isDelivered => shippingStatus == 'delivered';
  bool get isCancelled => shippingStatus == 'cancelled';

  int get totalItems => items.fold(0, (sum, item) => sum + item.quantity);
}

class Customer {
  final String id;
  final String email;

  Customer({
    required this.id,
    required this.email,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      id: json['_id']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'email': email,
    };
  }
}

class OrderItem {
  final String id;
  final String productName;
  final Product product;
  final int quantity;
  final double unitPrice;
  final double totalCost;

  OrderItem({
    required this.id,
    required this.productName,
    required this.product,
    required this.quantity,
    required this.unitPrice,
    required this.totalCost,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['_id']?.toString() ?? '',
      productName: json['productName']?.toString() ?? '',
      product: Product.fromJson(json['productId'] ?? {}),
      quantity: (json['quantity'] as int?) ?? 0,
      unitPrice: (json['unitPrice'] as num?)?.toDouble() ?? 0.0,
      totalCost: (json['totalCost'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'productName': productName,
      'productId': product.toJson(),
      'quantity': quantity,
      'unitPrice': unitPrice,
      'totalCost': totalCost,
    };
  }

  String get formattedUnitPrice => '\$${unitPrice.toStringAsFixed(2)}';
  String get formattedTotalCost => '\$${totalCost.toStringAsFixed(2)}';
}

class Product {
  final String id;
  final String productName;
  final double cost;

  Product({
    required this.id,
    required this.productName,
    required this.cost,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['_id']?.toString() ?? '',
      productName: json['productName']?.toString() ?? '',
      cost: (json['cost'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'productName': productName,
      'cost': cost,
    };
  }

  String get formattedCost => '\$${cost.toStringAsFixed(2)}';
}

class ShippingAddress {
  final String street;
  final String city;
  final String state;
  final String zipCode;
  final String country;

  ShippingAddress({
    required this.street,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
  });

  factory ShippingAddress.fromJson(Map<String, dynamic> json) {
    return ShippingAddress(
      street: json['street']?.toString() ?? '',
      city: json['city']?.toString() ?? '',
      state: json['state']?.toString() ?? '',
      zipCode: json['zipCode']?.toString() ?? '',
      country: json['country']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'street': street,
      'city': city,
      'state': state,
      'zipCode': zipCode,
      'country': country,
    };
  }

  String get fullAddress => '$street, $city, $state $zipCode, $country';
}

class OrderResponse {
  final List<OrderModel> orders;
  final int totalDocs;
  final int limit;
  final int totalPages;
  final int page;
  final bool hasPrevPage;
  final bool hasNextPage;

  OrderResponse({
    required this.orders,
    required this.totalDocs,
    required this.limit,
    required this.totalPages,
    required this.page,
    required this.hasPrevPage,
    required this.hasNextPage,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(
      orders: List<OrderModel>.from(
        (json['docs'] ?? []).map((order) => OrderModel.fromJson(order)),
      ),
      totalDocs: (json['totalDocs'] as int?) ?? 0,
      limit: (json['limit'] as int?) ?? 0,
      totalPages: (json['totalPages'] as int?) ?? 0,
      page: (json['page'] as int?) ?? 1,
      hasPrevPage: (json['hasPrevPage'] as bool?) ?? false,
      hasNextPage: (json['hasNextPage'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'docs': orders.map((order) => order.toJson()).toList(),
      'totalDocs': totalDocs,
      'limit': limit,
      'totalPages': totalPages,
      'page': page,
      'hasPrevPage': hasPrevPage,
      'hasNextPage': hasNextPage,
    };
  }
}