import 'package:json_annotation/json_annotation.dart';
part 'product_model.g.dart';

@JsonSerializable()
class Brand {
  @JsonKey(name: '_id')
  final String id;
  final String brandName;

  Brand({
    required this.id,
    required this.brandName,
  });

  factory Brand.fromJson(Map<String, dynamic> json) => _$BrandFromJson(json);
  Map<String, dynamic> toJson() => _$BrandToJson(this);
}

@JsonSerializable()
class ProductModel {
  @JsonKey(name: '_id')
  final String id;

  final String productName;
  final String ownerId;
  final double cost;

  @JsonKey(name: 'productImages')
  final List<String> images;

  final String description;
  final String stockStatus;
  final Brand? brand;
  final String createdAt;
  final String updatedAt;

  @JsonKey(name: '__v')
  final int version;

  ProductModel({
    required this.id,
    required this.productName,
    required this.ownerId,
    required this.cost,
    required this.images,
    required this.description,
    required this.stockStatus,
    required this.brand,
    required this.createdAt,
    required this.updatedAt,
    required this.version,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => _$ProductModelFromJson(json);
  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  // ========== BASIC PROPERTIES ==========
  bool get isInStock => stockStatus == 'in-stock';
  bool get isOutOfStock => stockStatus == 'out-of-stock';

  DateTime get parsedCreatedAt {
    try {
      return DateTime.parse(createdAt);
    } catch (e) {
      print('Error parsing createdAt: $createdAt');
      return DateTime.now();
    }
  }

  // ========== IMAGE HANDLING ==========
  String get firstImage {
    if (images.isEmpty) {
      return 'assets/images/placeholder.jpg';
    }

    final String imageName = images.first;

    // If it's already a full URL, return as is
    if (imageName.startsWith('http://') || imageName.startsWith('https://')) {
      return imageName;
    }

    // If it's just a filename, construct Cloudinary URL
    return 'https://res.cloudinary.com/YOUR_CLOUD_NAME/image/upload/YOUR_FOLDER/$imageName';
  }

  // ========== PRICING PROPERTIES ==========

  // Use actual cost as dynamic base price
  double get dynamicBasePrice => cost;

  // Formatted prices
  String get formattedPrice => '\$${cost.toStringAsFixed(2)}';
  String get formattedDynamicPrice => '\$${dynamicBasePrice.toStringAsFixed(2)}';
  String get formattedOriginalPrice => '\$${cost.toStringAsFixed(2)}';

  // Discount logic
  bool get shouldShowOriginalPrice {
    // Show original price if there's a discount
    return discountPercentage > 0;
  }

  int get discountPercentage {
    // Simple discount logic - you can customize this
    if (productName.toLowerCase().contains('sale')) return 20;
    if (cost > 100) return 15;
    if (cost > 50) return 10;
    return 0;
  }

  // Premium product check
  bool get isPremiumProduct {
    return productName.toLowerCase().contains('premium') ||
        productName.toLowerCase().contains('luxury') ||
        productName.toLowerCase().contains('deluxe') ||
        cost > 100;
  }

  // Price category
  String get priceCategory {
    if (cost < 30) return 'Budget';
    if (cost < 100) return 'Standard';
    if (cost < 200) return 'Premium';
    return 'Luxury';
  }

  // Total price calculation
  double calculateTotalPrice(String location) {
    // Simple calculation: cost + tax + shipping
    double taxRate = _getTaxRateForLocation(location);
    double shippingCost = _getShippingCost(location);

    double taxAmount = cost * taxRate;
    return cost + taxAmount + shippingCost;
  }

  // ========== PRIVATE HELPER METHODS ==========

  double _getTaxRateForLocation(String location) {
    final locationRates = {
      'new york': 0.08875,
      'california': 0.0825,
      'texas': 0.0825,
      'florida': 0.070,
    };

    for (final entry in locationRates.entries) {
      if (location.toLowerCase().contains(entry.key)) {
        return entry.value;
      }
    }

    return 0.08; // Default tax rate
  }

  double _getShippingCost(String location) {
    double baseShipping = 5.00;

    // Premium products might have higher shipping
    if (isPremiumProduct) {
      baseShipping += 3.00;
    }

    // Location-based adjustments
    if (location.toLowerCase().contains('remote') || location.toLowerCase().contains('rural')) {
      baseShipping += 5.00;
    }

    return baseShipping;
  }

  // ========== EXISTING PRICING METHODS (Keep these if you need them) ==========

  static double _calculateTotalPrice(double productPrice, String location, String productName) {
    double basePrice = _calculateBasePrice(productPrice, productName);
    double taxRate = _getTaxRateForLocationStatic(location);
    double taxAmount = basePrice * taxRate;
    double shippingCost = _getShippingCostStatic(location, productName);

    double totalPrice = basePrice + taxAmount + shippingCost;
    return totalPrice;
  }

  static double _calculateBasePrice(double productPrice, String productName) {
    final name = productName.toLowerCase();

    // Premium products get higher prices
    if (_containsAny(name, ['premium', 'pro', 'deluxe', 'luxury', 'exclusive', 'limited'])) {
      return productPrice * 1.5;
    }

    // Budget products get discounts
    if (_containsAny(name, ['budget', 'economy', 'basic', 'standard', 'essential'])) {
      return productPrice * 0.8;
    }

    return productPrice;
  }

  static double _getShippingCostStatic(String location, String productName) {
    double baseShipping = 5.00;
    final name = productName.toLowerCase();

    if (_containsAny(name, ['premium', 'luxury', 'fragile', 'electronic'])) {
      baseShipping += 3.00;
    }

    if (location.toLowerCase().contains('remote') || location.toLowerCase().contains('rural')) {
      baseShipping += 5.00;
    }

    return baseShipping;
  }

  static double _getTaxRateForLocationStatic(String location) {
    final locationRates = {
      'new york': 0.08875,
      'california': 0.0825,
      'texas': 0.0825,
      'florida': 0.070,
      'remote': 0.065,
    };

    for (final entry in locationRates.entries) {
      if (location.toLowerCase().contains(entry.key)) {
        return entry.value;
      }
    }

    return 0.08;
  }

  static bool _containsAny(String text, List<String> keywords) {
    for (final keyword in keywords) {
      if (text.contains(keyword)) {
        return true;
      }
    }
    return false;
  }

  // Keep your existing static methods if needed
  static bool _shouldShowOriginalPrice(String productName) {
    final name = productName.toLowerCase();
    return _containsAny(name, ['sale', 'clearance', 'discount', 'deal', 'offer']);
  }

  static int _getDiscountPercentage(String productName, double originalPrice) {
    final name = productName.toLowerCase();
    double dynamicPrice = _calculateBasePrice(originalPrice, productName);

    if (dynamicPrice < originalPrice) {
      return ((1 - dynamicPrice / originalPrice) * 100).round();
    }

    return 0;
  }

  static bool _isPremiumProduct(String productName) {
    final name = productName.toLowerCase();
    return _containsAny(name, ['premium', 'pro', 'deluxe', 'luxury', 'exclusive']);
  }

  static Map<String, double> _getPriceBreakdown(double productPrice, String location, String productName) {
    double basePrice = _calculateBasePrice(productPrice, productName);
    double taxRate = _getTaxRateForLocationStatic(location);
    double taxAmount = basePrice * taxRate;
    double shippingCost = _getShippingCostStatic(location, productName);
    double totalPrice = basePrice + taxAmount + shippingCost;

    return {
      'basePrice': basePrice,
      'taxAmount': taxAmount,
      'shippingCost': shippingCost,
      'totalPrice': totalPrice,
    };
  }
}