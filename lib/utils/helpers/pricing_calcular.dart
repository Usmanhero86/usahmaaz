class UPricingCalculator {
  // Calculate price based on tax, shipping, and product name
  static double calculateTotalPrice(double productPrice, String location, String productName) {
    double basePrice = _calculateBasePrice(productPrice, productName);
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = basePrice * taxRate;
    double shippingCost = getShippingCost(location, productName);

    double totalPrice = basePrice + taxAmount + shippingCost;
    return totalPrice;
  }

  // Calculate dynamic base price based on product name
  static double _calculateBasePrice(double productPrice, String productName) {
    final name = productName.toLowerCase();

    // Premium products get higher prices
    if (_containsAny(name, ['premium', 'pro', 'deluxe', 'luxury', 'exclusive', 'limited'])) {
      return productPrice * 1.5; // 50% premium
    }

    // Budget products get discounts
    if (_containsAny(name, ['budget', 'economy', 'basic', 'standard', 'essential'])) {
      return productPrice * 0.8; // 20% discount
    }

    // Brand-based pricing
    if (_containsAny(name, ['nike', 'adidas', 'jordan', 'apple', 'samsung'])) {
      return productPrice * 1.3; // 30% premium for brands
    }

    // Sale items
    if (_containsAny(name, ['sale', 'clearance', 'discount', 'deal'])) {
      return productPrice * 0.7; // 30% discount
    }

    // Category-based pricing
    if (_containsAny(name, ['iphone', 'macbook', 'laptop', 'tablet'])) {
      return productPrice * 1.4; // 40% premium for electronics
    }

    if (_containsAny(name, ['shoe', 'sneaker', 'footwear'])) {
      return productPrice * 1.2; // 20% premium for shoes
    }

    return productPrice; // Default price
  }

  // Calculate shipping cost based on location and product type
  static double getShippingCost(String location, String productName) {
    double baseShipping = 5.00;
    final name = productName.toLowerCase();

    // Premium products might have higher shipping
    if (_containsAny(name, ['premium', 'luxury', 'fragile', 'electronic'])) {
      baseShipping += 3.00;
    }

    // Heavy items
    if (_containsAny(name, ['furniture', 'appliance', 'equipment'])) {
      baseShipping += 10.00;
    }

    // Location-based adjustments
    if (location.toLowerCase().contains('remote') || location.toLowerCase().contains('rural')) {
      baseShipping += 5.00;
    }

    return baseShipping;
  }

  // Calculate tax
  static String calculateTax(double productPrice, String location, String productName) {
    double basePrice = _calculateBasePrice(productPrice, productName);
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = basePrice * taxRate;
    return taxAmount.toStringAsFixed(2);
  }

  // Calculate shipping cost for display
  static String calculateShippingCost(double productPrice, String location, String productName) {
    double shippingCost = getShippingCost(location, productName);
    return shippingCost.toStringAsFixed(2);
  }

  // Get tax rate based on location
  static double getTaxRateForLocation(String location) {
    // You can expand this with actual tax rates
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

    return 0.08; // Default tax rate
  }

  // Check if product should show original price
  static bool shouldShowOriginalPrice(String productName) {
    final name = productName.toLowerCase();
    return _containsAny(name, ['sale', 'clearance', 'discount', 'deal', 'offer']);
  }

  // Get discount percentage
  static int getDiscountPercentage(String productName, double originalPrice) {
    final name = productName.toLowerCase();
    double dynamicPrice = _calculateBasePrice(originalPrice, productName);

    if (dynamicPrice < originalPrice) {
      return ((1 - dynamicPrice / originalPrice) * 100).round();
    }

    return 0;
  }

  // Check if product is premium
  static bool isPremiumProduct(String productName) {
    final name = productName.toLowerCase();
    return _containsAny(name, ['premium', 'pro', 'deluxe', 'luxury', 'exclusive']);
  }

  // Helper method to check if text contains any keywords
  static bool _containsAny(String text, List<String> keywords) {
    for (final keyword in keywords) {
      if (text.contains(keyword)) {
        return true;
      }
    }
    return false;
  }

  // Get price breakdown for detailed view
  static Map<String, double> getPriceBreakdown(double productPrice, String location, String productName) {
    double basePrice = _calculateBasePrice(productPrice, productName);
    double taxRate = getTaxRateForLocation(location);
    double taxAmount = basePrice * taxRate;
    double shippingCost = getShippingCost(location, productName);
    double totalPrice = basePrice + taxAmount + shippingCost;

    return {
      'basePrice': basePrice,
      'taxAmount': taxAmount,
      'shippingCost': shippingCost,
      'totalPrice': totalPrice,
    };
  }
}