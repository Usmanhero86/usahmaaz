import 'package:flutter/material.dart';

class OrderResponse {
  final List<OrderModel> docs;
  final int totalDocs;
  final int limit;
  final int totalPages;
  final int page;
  final int pagingCounter;
  final bool hasPrevPage;
  final bool hasNextPage;
  final int? prevPage;
  final int? nextPage;

  OrderResponse({
    required this.docs,
    required this.totalDocs,
    required this.limit,
    required this.totalPages,
    required this.page,
    required this.pagingCounter,
    required this.hasPrevPage,
    required this.hasNextPage,
    this.prevPage,
    this.nextPage,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) {
    return OrderResponse(
      docs: List<OrderModel>.from(
        json['docs'].map((x) => OrderModel.fromJson(x)),
      ),
      totalDocs: json['totalDocs'],
      limit: json['limit'],
      totalPages: json['totalPages'],
      page: json['page'],
      pagingCounter: json['pagingCounter'],
      hasPrevPage: json['hasPrevPage'],
      hasNextPage: json['hasNextPage'],
      prevPage: json['prevPage'],
      nextPage: json['nextPage'],
    );
  }

  Map<String, dynamic> toJson() => {
    'docs': List<dynamic>.from(docs.map((x) => x.toJson())),
    'totalDocs': totalDocs,
    'limit': limit,
    'totalPages': totalPages,
    'page': page,
    'pagingCounter': pagingCounter,
    'hasPrevPage': hasPrevPage,
    'hasNextPage': hasNextPage,
    'prevPage': prevPage,
    'nextPage': nextPage,
  };
}

class OrderModel {
  final ShippingAddress shippingAddress;
  final String id;
  final CustomerId? customerId;
  final List<OrderItem> items;
  final double totalAmount;
  final String shippingStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int version;

  OrderModel({
    required this.shippingAddress,
    required this.id,
    this.customerId,
    required this.items,
    required this.totalAmount,
    required this.shippingStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      shippingAddress: ShippingAddress.fromJson(json['shippingAddress']),
      id: json['_id'],
      customerId: json['customerId'] != null
          ? CustomerId.fromJson(json['customerId'])
          : null,
      items: List<OrderItem>.from(
        json['items'].map((x) => OrderItem.fromJson(x)),
      ),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      shippingStatus: json['shippingStatus'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      version: json['__v'],
    );
  }

  Map<String, dynamic> toJson() => {
    'shippingAddress': shippingAddress.toJson(),
    '_id': id,
    'customerId': customerId?.toJson(),
    'items': List<dynamic>.from(items.map((x) => x.toJson())),
    'totalAmount': totalAmount,
    'shippingStatus': shippingStatus,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    '__v': version,
  };

  // Helper getters for UI
  String get formattedDate => _formatDate(createdAt);
  String get orderNumber => id.substring(id.length - 6).toUpperCase();
  String get statusDisplayText => _getStatusDisplayText(shippingStatus);
  Color get statusColor => _getStatusColor(shippingStatus);

  String _formatDate(DateTime date) {
    return '${date.day} ${_getMonthName(date.month)}, ${date.year}';
  }

  String _getMonthName(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }

  String _getStatusDisplayText(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return 'Processing';
      case 'shipped':
        return 'Shipped';
      case 'delivered':
        return 'Delivered';
      case 'cancelled':
        return 'Cancelled';
      default:
        return status;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'shipped':
        return Colors.blue;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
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
      street: json['street'],
      city: json['city'],
      state: json['state'],
      zipCode: json['zipCode'],
      country: json['country'],
    );
  }

  Map<String, dynamic> toJson() => {
    'street': street,
    'city': city,
    'state': state,
    'zipCode': zipCode,
    'country': country,
  };

  String get fullAddress => '$street, $city, $state $zipCode, $country';
}

class CustomerId {
  final String id;
  final String email;

  CustomerId({
    required this.id,
    required this.email,
  });

  factory CustomerId.fromJson(Map<String, dynamic> json) {
    return CustomerId(
      id: json['_id'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() => {
    '_id': id,
    'email': email,
  };
}

class OrderItem {
  final String productName;
  final String? productId;
  final int quantity;
  final double unitPrice;
  final double totalCost;
  final String id;

  OrderItem({
    required this.productName,
    this.productId,
    required this.quantity,
    required this.unitPrice,
    required this.totalCost,
    required this.id,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productName: json['productName'],
      productId: json['productId'],
      quantity: json['quantity'],
      unitPrice: (json['unitPrice'] as num).toDouble(),
      totalCost: (json['totalCost'] as num).toDouble(),
      id: json['_id'],
    );
  }

  Map<String, dynamic> toJson() => {
    'productName': productName,
    'productId': productId,
    'quantity': quantity,
    'unitPrice': unitPrice,
    'totalCost': totalCost,
    '_id': id,
  };
}