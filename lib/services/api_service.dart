import 'dart:convert';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import '../features/authentication/personalisation/models/profile_model.dart';
import '../features/authentication/personalisation/models/user/user_model.dart';
import '../features/shop/models/brand_model.dart';
import '../features/shop/models/order_model.dart';
import '../features/shop/models/product_model.dart';

class ApiService extends GetxService {
  static const String baseUrl = 'https://task5-node.onrender.com';

  // Headers
  Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<bool> testConnection() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/'));
      return response.statusCode == 200;
    } catch (e) {
      print('❌ API Connection Test Failed: $e');
      return false;
    }
  }
  // Signup API function
  Future<UserModel?> signup({required String fullName, required String email, required String password,}) async {
    try {
      print('🔄 Attempting signup: $email');

      final uri = Uri.parse('$baseUrl/auth/register');
      final body = jsonEncode({
        'fullName': fullName,
        'email': email,
        'password': password,
        'role': 'customer',
      });

      final response = await http.post(uri, headers: headers, body: body);

      print('🔍 API Response Status: ${response.statusCode}');
      print('🔍 API Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);

        // Debug: Print the response structure
        print('🔍 Response Data: $responseData');

        final nameParts = fullName.split(' ');
        final firstName = nameParts.isNotEmpty ? nameParts.first : '';
        final lastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';

        return UserModel(
          id: responseData['id'] ?? responseData['_id'] ?? '',
          firstName: firstName,
          lastName: lastName,
          userName: email.split('@').first,
          email: responseData['email'] ?? email,
          phoneNumber: '',
          profilePicture: '',
          role: responseData['role'] ?? 'customer',
          createdAt: responseData['createdAt'] ?? DateTime.now().toIso8601String(),
        );
      } else {
        // Handle JSON parsing for error response
        try {
          final errorData = jsonDecode(response.body);
          final errorMessage = errorData['errors']?[0]?['msg'] ??
              errorData['message'] ??
              errorData['error'] ??
              'Signup failed: ${response.statusCode}';
          throw Exception(errorMessage);
        } catch (jsonError) {
          // If JSON parsing fails, use the raw response
          throw Exception('Signup failed: ${response.statusCode} - ${response.body}');
        }
      }
    } catch (e) {
      print('❌ Signup API Error: $e');
      throw Exception('Signup error: $e');
    }
  }
// Login API function
  Future<UserModel?> login({required String email, required String password}) async {
    try {
      print('🔄 Attempting login: $email');

      final response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: headers,
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      print('🔍 Login API Response Status: ${response.statusCode}');
      print('🔍 Login API Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);

        // Extract user data from response
        final userData = responseData['user'] ?? responseData;

        // ✅ ENHANCED: Return complete UserModel with all fields
        return UserModel(
          id: userData['id'] ?? userData['_id'] ?? '',
          firstName: userData['firstName'] ?? userData['fullName']?.split(' ').first ?? '',
          lastName: userData['lastName'] ?? userData['fullName']?.split(' ').last ?? '',
          userName: userData['userName'] ?? email.split('@').first,
          email: userData['email'] ?? email,
          phoneNumber: userData['phoneNumber'] ?? '',
          profilePicture: userData['profilePicture'] ?? '',
          role: userData['role'] ?? 'customer',
          createdAt: userData['createdAt'] ?? DateTime.now().toIso8601String(),
        );
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ??
            errorData['error'] ??
            'Login failed with status: ${response.statusCode}';

        throw Exception(errorMessage);
      }
    } catch (e) {
      print('❌ Login API Error: $e');
      throw Exception('Unable to login. Please check your credentials and try again.');
    }
  }
  // Get all products
  Future<List<ProductModel>> getProducts() async {
    try {
      print('🔄 Fetching products...');

      final response = await http.get(
        Uri.parse('$baseUrl/products'),
        headers: headers,
      );

      print('🔍 Products API Response Status: ${response.statusCode}');
      print('🔍 Products API Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> responseData = jsonDecode(response.body);

        // Convert each item to ProductModel
        final List<ProductModel> products = responseData
            .map((item) => ProductModel.fromJson(item))
            .toList();

        print('✅ Fetched ${products.length} products');
        return products;
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? errorData['error'] ?? 'Failed to fetch products: ${response.statusCode}';
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('❌ Get Products API Error: $e');
      throw Exception('Unable to fetch products. Please try again.');
    }
  }
  // Get single product by ID
  Future<ProductModel> getProductById(String productId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products/$productId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return ProductModel.fromJson(responseData);
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to fetch product: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Get Product by ID Error: $e');
      throw Exception('Unable to fetch product details.');
    }
  }

  // Get products by category (if your API supports it)
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/products?category=$category'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> responseData = jsonDecode(response.body);
        return responseData.map((item) => ProductModel.fromJson(item)).toList();
      } else {
        throw Exception('Failed to fetch products by category: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Unable to fetch category products.');
    }
  }


// Get all brands
  Future<List<BrandModel>> getBrands() async {
    try {
      print('🔄 Fetching brands from API...');

      final response = await http.get(
        Uri.parse('$baseUrl/brands'), // Adjust endpoint based on your API
        headers: headers,
      );

      print('🔍 Brands API Response Status: ${response.statusCode}');
      print('🔍 Brands API Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> responseData = jsonDecode(response.body);

        // Convert each item to BrandModel
        final List<BrandModel> brands = responseData
            .map((item) => BrandModel.fromJson(item))
            .toList();

        print('✅ Fetched ${brands.length} brands from API');
        return brands;
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? errorData['error'] ?? 'Failed to fetch brands: ${response.statusCode}';
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('❌ Get Brands API Error: $e');
      throw Exception('Unable to fetch brands. Please try again.');
    }
  }

// Get single brand by ID
  Future<BrandModel> getBrandById(String brandId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/brands/$brandId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return BrandModel.fromJson(responseData);
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to fetch brand: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Get Brand by ID Error: $e');
      throw Exception('Unable to fetch brand details.');
    }
  }

//  new brand
  Future<BrandModel> createBrand(String brandName) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/brands'),
        headers: headers,
        body: jsonEncode({
          'brandName': brandName,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return BrandModel.fromJson(responseData);
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to create brand: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Create Brand Error: $e');
      throw Exception('Unable to create brand. Please try again.');
    }
  }

  // Get all orders for a customer
  Future<OrderResponse> getOrders({int page = 1, int limit = 10}) async {
    try {
      print('🔄 Fetching orders... page: $page, limit: $limit');

      final response = await http.get(
        Uri.parse('$baseUrl/orders?page=$page&limit=$limit'), // Adjust endpoint if different
        headers: headers,
      );

      print('🔍 Orders API Response Status: ${response.statusCode}');
      print('🔍 Orders API Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final OrderResponse orderResponse = OrderResponse.fromJson(responseData);

        print('✅ Fetched ${orderResponse.orders.length} orders');
        return orderResponse;
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? errorData['error'] ?? 'Failed to fetch orders: ${response.statusCode}';
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('❌ Get Orders API Error: $e');
      throw Exception('Unable to fetch orders. Please try again.');
    }
  }

  // Get single order by ID
  Future<OrderModel> getOrderById(String orderId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/orders/$orderId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return OrderModel.fromJson(responseData);
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to fetch order: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Get Order by ID Error: $e');
      throw Exception('Unable to fetch order details.');
    }
  }

  // Get orders by status
  Future<OrderResponse> getOrdersByStatus(String status, {int page = 1, int limit = 10}) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/orders?status=$status&page=$page&limit=$limit'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return OrderResponse.fromJson(responseData);
      } else {
        throw Exception('Failed to fetch orders by status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Unable to fetch orders by status.');
    }
  }

  // Create new order
  Future<OrderModel> createOrder(Map<String, dynamic> orderData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/orders'),
        headers: headers,
        body: jsonEncode(orderData),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return OrderModel.fromJson(responseData);
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to create order: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Create Order Error: $e');
      throw Exception('Unable to create order. Please try again.');
    }
  }

  // Change password
  Future<bool> changePassword(String currentPassword, String newPassword) async {
    try {
      print('🔄 Changing password...');

      final storage = GetStorage();
      final String? userId = storage.read('userId');

      if (userId == null || userId.isEmpty) {
        throw Exception('User not logged in');
      }

      final response = await http.put(
        Uri.parse('$baseUrl/users/$userId/password'),
        headers: headers,
        body: jsonEncode({
          'currentPassword': currentPassword,
          'newPassword': newPassword,
        }),
      );

      if (response.statusCode == 200) {
        print('✅ Password changed successfully');
        return true;
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? errorData['error'] ?? 'Failed to change password: ${response.statusCode}';
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('❌ Change Password API Error: $e');
      throw Exception('Unable to change password. Please try again.');
    }
  }

  // Delete user account
  Future<bool> deleteAccount() async {
    try {
      print('🔄 Deleting user account...');

      final storage = GetStorage();
      final String? userId = storage.read('userId');

      if (userId == null || userId.isEmpty) {
        throw Exception('User not logged in');
      }

      final response = await http.delete(
        Uri.parse('$baseUrl/users/$userId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        print('✅ Account deleted successfully');

        // Clear local storage
        await storage.erase();

        return true;
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? errorData['error'] ?? 'Failed to delete account: ${response.statusCode}';
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('❌ Delete Account API Error: $e');
      throw Exception('Unable to delete account. Please try again.');
    }
  }

  // Add this method to your ApiService class
  Future<void> testImageUrls() async {
    try {
      final products = await getProducts();

      for (final product in products) {
        print('\n🔍 Testing image URLs for: ${product.productName}');
        print('🖼️ First image URL: ${product.firstImage}');

        // Test if the image URL is accessible
        try {
          final response = await http.head(Uri.parse(product.firstImage));
          print('✅ Image URL status: ${response.statusCode}');

          if (response.statusCode != 200) {
            print('❌ Image might not exist at: ${product.firstImage}');
          }
        } catch (e) {
          print('❌ Cannot access image URL: $e');
        }
      }
    } catch (e) {
      print('❌ Error testing image URLs: $e');
    }
  }

  // Add to your ApiService class
  Future<List<String>> getPromoBanners() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/promo-banners'), // Adjust endpoint
        headers: headers,
      );

      if (response.statusCode == 200) {
        final List<dynamic> responseData = jsonDecode(response.body);
        return responseData.map((item) => item.toString()).toList();
      } else {
        throw Exception('Failed to fetch promo banners');
      }
    } catch (e) {
      print('❌ Get Promo Banners Error: $e');
      throw Exception('Unable to fetch promo banners.');
    }
  }


// Create product with Cloudinary image URLs
  Future<ProductModel?> createProductWithImages({
    required String productName,
    required double cost,
    required String description,
    required String ownerId,
    required List<String> imageUrls,
    String stockStatus = 'in-stock',
  }) async {
    try {
      print('🔄 Creating product with Cloudinary images...');

      final response = await http.post(
        Uri.parse('$baseUrl/products'),
        headers: headers,
        body: jsonEncode({
          'productName': productName,
          'ownerId': ownerId,
          'cost': cost,
          'productImages': imageUrls,
          'description': description,
          'stockStatus': stockStatus,
        }),
      );

      print('🔍 Create Product Response Status: ${response.statusCode}');
      print('🔍 Create Product Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return ProductModel.fromJson(responseData);
      } else {
        final errorData = jsonDecode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to create product');
      }
    } catch (e) {
      print('❌ Create Product Error: $e');
      throw Exception('Unable to create product. Please try again.');
    }
  }

// Update product with new images
  Future<ProductModel?> updateProductWithImages({
    required String productId,
    required String productName,
    required double cost,
    required String description,
    required List<String> imageUrls,
    String stockStatus = 'in-stock',
  }) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/products/$productId'),
        headers: headers,
        body: jsonEncode({
          'productName': productName,
          'cost': cost,
          'productImages': imageUrls,
          'description': description,
          'stockStatus': stockStatus,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return ProductModel.fromJson(responseData);
      } else {
        throw Exception('Failed to update product');
      }
    } catch (e) {
      print('❌ Update Product Error: $e');
      throw Exception('Unable to update product. Please try again.');
    }
  }


// Get user profile
  Future<UserModel> getProfile() async {
    try {
      print('🔄 Fetching user profile...');

      final storage = GetStorage();
      final String? userId = storage.read('userId');

      if (userId == null || userId.isEmpty) {
        throw Exception('User not logged in');
      }

      final response = await http.get(
        Uri.parse('$baseUrl/users/$userId'),
        headers: headers,
      );

      print('🔍 Profile API Response Status: ${response.statusCode}');
      print('🔍 Profile API Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final UserModel user = UserModel.fromJson(responseData);

        print('✅ Fetched profile: ${user.email}');
        return user;
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? errorData['error'] ?? 'Failed to fetch profile: ${response.statusCode}';
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('❌ Get Profile API Error: $e');
      throw Exception('Unable to fetch profile. Please try again.');
    }
  }

// Update user profile
  Future<UserModel> updateProfile(Map<String, dynamic> profileData) async {
    try {
      print('🔄 Updating user profile...');

      final storage = GetStorage();
      final String? userId = storage.read('userId');

      if (userId == null || userId.isEmpty) {
        throw Exception('User not logged in');
      }

      final response = await http.put(
        Uri.parse('$baseUrl/users/$userId'),
        headers: headers,
        body: jsonEncode(profileData),
      );

      print('🔍 Update Profile API Response Status: ${response.statusCode}');
      print('🔍 Update Profile API Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final UserModel updatedUser = UserModel.fromJson(responseData);

        // Update local storage
        storage.write('user', updatedUser.toJson());

        print('✅ Profile updated successfully: ${updatedUser.email}');
        return updatedUser;
      } else {
        final errorData = jsonDecode(response.body);
        final errorMessage = errorData['message'] ?? errorData['error'] ?? 'Failed to update profile: ${response.statusCode}';
        throw Exception(errorMessage);
      }
    } catch (e) {
      print('❌ Update Profile API Error: $e');
      throw Exception('Unable to update profile. Please try again.');
    }
  }
}