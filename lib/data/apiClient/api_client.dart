import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';

class ApiClient {
  // Use 10.0.2.2 for Android emulator, localhost for iOS/web
  // For physical Android device, use your machine's IP address
  static String get baseUrl {
    // Production server URL
    return 'http://94.131.82.54:15030/api';
  }
  
  static const String authToken = 'auth_token';
  static const String userIdKey = 'user_id';
  final storage = GetStorage();

  // Headers with authentication
  Map<String, String> get headers {
    final token = storage.read(authToken);
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // Save token
  Future<void> saveToken(String token) async {
    await storage.write(authToken, token);
  }

  // Clear token
  Future<void> clearToken() async {
    await storage.remove(authToken);
    await clearUserId(); // Also clear userId when clearing token
  }

  // Get token
  String? getToken() {
    return storage.read(authToken);
  }

  // Save userId
  Future<void> saveUserId(String userId) async {
    await storage.write(userIdKey, userId);
  }

  // Clear userId
  Future<void> clearUserId() async {
    await storage.remove(userIdKey);
  }

  // Get userId
  String? getUserId() {
    return storage.read(userIdKey);
  }
  
  // Get current language for API calls
  String get currentLanguage {
    try {
      // Try to get from storage first, fallback to 'ru'
      return storage.read('selected_language') ?? 'ru';
    } catch (e) {
      return 'ru'; // fallback to Russian
    }
  }
  
  // Add language parameter to URL
  String addLanguageParam(String url) {
    final separator = url.contains('?') ? '&' : '?';
    return '$url${separator}lang=$currentLanguage';
  }

  // Registration
  Future<Map<String, dynamic>> register({
    required String phone,
    required String password,
    String countryCode = 'KZ',
  }) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiClient.baseUrl}/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'phone': phone,
          'password': password,
          'countryCode': countryCode,
        }),
      );

      final data = jsonDecode(response.body);
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Registration successful
        return {
          'success': true, 
          'message': data['message'] ?? 'User registered successfully',
          'user': data['user']
        };
      } else {
        return {
          'success': false,
          'error': data['message'] ?? 'Registration failed'
        };
      }
    } catch (e) {
      return {'success': false, 'error': 'Network error: ${e.toString()}'};
    }
  }

  // Login
  Future<Map<String, dynamic>> login({
    required String phone,
    required String password,
  }) async {
    try {
      print('🔄 [API] Attempting login to: ${ApiClient.baseUrl}/auth/login');
      print('🔄 [API] Phone: $phone');
      
      final response = await http.post(
        Uri.parse('${ApiClient.baseUrl}/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'phone': phone,
          'password': password,
        }),
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Response status: ${response.statusCode}');
      print('✅ [API] Response body: ${response.body}');

      final data = jsonDecode(response.body);
      
      if (response.statusCode == 200) {
        // Login successful - save token and userId
        if (data['token'] != null) {
          await saveToken(data['token']);
        }
        if (data['user'] != null && data['user']['id'] != null) {
          await saveUserId(data['user']['id'].toString());
        }
        return {
          'success': true,
          'token': data['token'],
          'user': data['user']
        };
      } else if (response.statusCode == 401) {
        return {'success': false, 'error': 'Invalid credentials'};
      } else {
        return {
          'success': false,
          'error': data['message'] ?? 'Login failed'
        };
      }
    } catch (e) {
      print('❌ [API] Login error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Send OTP
  Future<Map<String, dynamic>> sendOtp(String phone) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiClient.baseUrl}/auth/send-otp'),
        headers: headers,
        body: jsonEncode({'phone': phone}),
      );

      final data = jsonDecode(response.body);
      
      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': data['message'] ?? 'OTP sent successfully',
          'expiresInMinutes': data['expiresInMinutes'] ?? 5
        };
      } else {
        return {
          'success': false,
          'error': data['message'] ?? 'Failed to send OTP'
        };
      }
    } catch (e) {
      return {'success': false, 'error': 'Network error: ${e.toString()}'};
    }
  }

  // Verify OTP
  Future<Map<String, dynamic>> verifyOtp({
    required String phone,
    required String otp,
  }) async {
    try {
      print('🔄 [API] Verifying OTP to: ${ApiClient.baseUrl}/auth/verify-phone');
      print('🔄 [API] Phone: $phone, OTP: $otp');
      
      final response = await http.post(
        Uri.parse('${ApiClient.baseUrl}/auth/verify-phone'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'phone': phone,
          'otp': otp,
        }),
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] OTP Response status: ${response.statusCode}');
      print('✅ [API] OTP Response body: ${response.body}');

      final data = jsonDecode(response.body);
      
      if (response.statusCode == 200) {
        return {
          'success': true,
          'message': data['message'] ?? 'Phone verified successfully',
          'user': data['user']
        };
      } else {
        return {
          'success': false,
          'error': data['error'] ?? data['message'] ?? 'Invalid OTP'
        };
      }
    } catch (e) {
      print('❌ [API] OTP verification error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Get Services
  Future<Map<String, dynamic>> getServices({
    String? cityId,
    String? categoryId,
    String? subcategoryId,
    String? search,
    double? price,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      print('🔄 [API] Fetching services from: ${ApiClient.baseUrl}/services');
      
      // Build query parameters
      final queryParams = <String, String>{};
      if (cityId != null) queryParams['cityId'] = cityId;
      if (categoryId != null) queryParams['categoryId'] = categoryId;
      if (subcategoryId != null) queryParams['subcategoryId'] = subcategoryId;
      if (search != null && search.isNotEmpty) queryParams['search'] = search;
      if (price != null) queryParams['price'] = price.toString();
      queryParams['page'] = page.toString();
      queryParams['limit'] = limit.toString();
      
      final uri = Uri.parse('${ApiClient.baseUrl}/services').replace(queryParameters: queryParams);
      
      final response = await http.get(
        uri,
        headers: headers,
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Services Response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('✅ [API] Services fetched: ${data['services']?.length ?? 0} items');
        return {
          'success': true,
          'data': data,
        };
      } else if (response.statusCode == 401) {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Unauthorized: Token missing'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? data['error'] ?? 'Failed to fetch services'
        };
      }
    } catch (e) {
      print('❌ [API] Services fetch error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Get Service by ID
  Future<Map<String, dynamic>> getServiceById(String serviceId) async {
    try {
      print('🔄 [API] Fetching service by ID: ${ApiClient.baseUrl}/services/$serviceId');
      
      final response = await http.get(
        Uri.parse('${ApiClient.baseUrl}/services/$serviceId'),
        headers: headers,
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Service Detail Response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else if (response.statusCode == 401) {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Unauthorized: Token missing'
        };
      } else if (response.statusCode == 404) {
        return {
          'success': false,
          'error': 'Service not found'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? data['error'] ?? 'Failed to fetch service'
        };
      }
    } catch (e) {
      print('❌ [API] Service detail fetch error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Get Advices (Public)
  Future<Map<String, dynamic>> getAdvices({
    int page = 1,
    int limit = 10,
    String? type,
    bool? isFeatured,
    String? search,
  }) async {
    try {
      print('🔄 [API] Fetching advices from: ${ApiClient.baseUrl}/advices');
      
      // Build query parameters
      final queryParams = <String, String>{};
      queryParams['page'] = page.toString();
      queryParams['limit'] = limit.toString();
      if (type != null) queryParams['type'] = type;
      if (isFeatured != null) queryParams['isFeatured'] = isFeatured.toString();
      if (search != null && search.isNotEmpty) queryParams['search'] = search;
      
      final uri = Uri.parse('${ApiClient.baseUrl}/advices').replace(queryParameters: queryParams);
      print('🔄 [API] Full advices URL: $uri');
      
      final response = await http.get(
        uri,
        headers: {
          'Content-Type': 'application/json',
          // Note: This is a public endpoint, no Authorization header needed
        },
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Advices Response status: ${response.statusCode}');
      print('✅ [API] Advices Response body: ${response.body}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('✅ [API] Advices fetched: ${data['advices']?.length ?? 0} items');
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? data['error'] ?? 'Failed to fetch advices'
        };
      }
    } catch (e) {
      print('❌ [API] Advices fetch error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running on port 10001.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Attach Google Account
  Future<Map<String, dynamic>?> attachGoogle({required String googleToken}) async {
    try {
      print('🔄 [API] Attaching Google account...');
      print('🔗 [API] URL: $baseUrl/auth/attach-google');

      final response = await http.post(
        Uri.parse('$baseUrl/auth/attach-google'),
        headers: headers,
        body: jsonEncode({'googleToken': googleToken}),
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout');
        },
      );

      print('✅ [API] Google attach response status: ${response.statusCode}');
      print('✅ [API] Google attach response body: ${response.body}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return null;
      }
    } catch (e) {
      print('❌ [API] Google attach error: $e');
      return null;
    }
  }

  // Create Service
  Future<Map<String, dynamic>> createService(Map<String, dynamic> serviceData) async {
    try {
      print('🔄 [API] Creating service...');
      print('🔗 [API] URL: $baseUrl/services');
      print('📤 [API] Service data: ${jsonEncode(serviceData)}');

      final response = await http.post(
        Uri.parse('$baseUrl/services'),
        headers: headers,
        body: jsonEncode(serviceData),
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Create service response status: ${response.statusCode}');
      print('✅ [API] Create service response body: ${response.body}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
          'message': 'Service created successfully'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? data['error'] ?? 'Failed to create service'
        };
      }
    } catch (e) {
      print('❌ [API] Create service error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Get Active Banners (Public)
  Future<Map<String, dynamic>> getActiveBanners() async {
    try {
      final url = '${ApiClient.baseUrl}/banners/active';
      print('🔄 [API] Fetching active banners from: $url');
      print('🔄 [API] Platform: ${Platform.operatingSystem}');
      
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Content-Type': 'application/json',
          // Note: This is a public endpoint, no Authorization header needed
        },
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Banners Response status: ${response.statusCode}');
      print('✅ [API] Banners Response body: ${response.body}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print('✅ [API] Banners fetched: ${data['banners']?.length ?? 0} items');
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? data['error'] ?? 'Failed to fetch banners'
        };
      }
    } catch (e) {
      print('❌ [API] Banners fetch error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running on port 10001.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Add to Favorites
  Future<Map<String, dynamic>> addToFavorites(String serviceId) async {
    try {
      print('🔄 [API] Adding to favorites: $serviceId');
      print('🔗 [API] URL: $baseUrl/favorites/services/$serviceId');
      
      final response = await http.post(
        Uri.parse('$baseUrl/favorites/services/$serviceId'),
        headers: headers,
        body: jsonEncode({}),
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Add to favorites response status: ${response.statusCode}');
      print('✅ [API] Add to favorites response body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        try {
          final data = jsonDecode(response.body);
          return {
            'success': true,
            'data': data,
            'message': 'Added to favorites successfully'
          };
        } catch (e) {
          return {
            'success': false,
            'error': 'Invalid response format from server'
          };
        }
      } else if (response.statusCode == 404) {
        return {
          'success': false,
          'error': 'Favorites feature is not available yet on the server'
        };
      } else {
        try {
          final data = jsonDecode(response.body);
          return {
            'success': false,
            'error': data['message'] ?? data['error'] ?? 'Failed to add to favorites'
          };
        } catch (e) {
          // Handle HTML error responses
          if (response.body.contains('Cannot POST')) {
            return {
              'success': false,
              'error': 'Favorites feature is not implemented on the server yet'
            };
          }
          return {
            'success': false,
            'error': 'Server error: ${response.statusCode}'
          };
        }
      }
    } catch (e) {
      print('❌ [API] Add to favorites error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running on port 10001.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Remove from Favorites
  Future<Map<String, dynamic>> removeFromFavorites(String serviceId) async {
    try {
      print('🔄 [API] Removing from favorites: $serviceId');
      print('🔗 [API] URL: $baseUrl/favorites/services/$serviceId');
      
      final response = await http.delete(
        Uri.parse('$baseUrl/favorites/services/$serviceId'),
        headers: headers,
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Remove from favorites response status: ${response.statusCode}');
      print('✅ [API] Remove from favorites response body: ${response.body}');

      if (response.statusCode == 200) {
        try {
          final data = jsonDecode(response.body);
          return {
            'success': true,
            'data': data,
            'message': 'Removed from favorites successfully'
          };
        } catch (e) {
          return {
            'success': false,
            'error': 'Invalid response format from server'
          };
        }
      } else if (response.statusCode == 404) {
        return {
          'success': false,
          'error': 'Favorites feature is not available yet on the server'
        };
      } else {
        try {
          final data = jsonDecode(response.body);
          return {
            'success': false,
            'error': data['message'] ?? data['error'] ?? 'Failed to remove from favorites'
          };
        } catch (e) {
          // Handle HTML error responses
          if (response.body.contains('Cannot DELETE')) {
            return {
              'success': false,
              'error': 'Favorites feature is not implemented on the server yet'
            };
          }
          return {
            'success': false,
            'error': 'Server error: ${response.statusCode}'
          };
        }
      }
    } catch (e) {
      print('❌ [API] Remove from favorites error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running on port 10001.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Get category by ID with subcategories
  Future<Map<String, dynamic>> getCategoryById(String categoryId) async {
    try {
      print('🔄 [API] Fetching category details: $categoryId');
      
      final uri = Uri.parse('$baseUrl/categories/$categoryId').replace(
        queryParameters: {'lang': 'ru'}
      );
      print('🔗 [API] URL: $uri');
      
      final response = await http.get(
        uri,
        headers: headers,
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Get category response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        return {
          'success': false,
          'error': 'Failed to fetch category details',
        };
      }
    } catch (e) {
      print('❌ [API] Error fetching category: $e');
      return {
        'success': false,
        'error': e.toString(),
      };
    }
  }
  
  // Get cities
  Future<Map<String, dynamic>> getCities() async {
    try {
      print('🔄 [API] Fetching cities');

      final uri = Uri.parse('$baseUrl/location/cities');
      print('📍 [API] Request URL: $uri');

      final response = await http.get(uri, headers: headers);
      print('✅ [API] Get cities response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        return {
          'success': false,
          'error': 'Failed to fetch cities',
        };
      }
    } catch (e) {
      print('❌ [API] Error fetching cities: $e');
      return {
        'success': false,
        'error': e.toString(),
      };
    }
  }

  // Get regions with optional country filter
  Future<Map<String, dynamic>> getRegions({String? country, String? lang}) async {
    try {
      print('🔄 [API] Fetching regions - country: $country, lang: $lang');

      final queryParams = <String, dynamic>{};
      if (country != null) queryParams['country'] = country;
      if (lang != null) queryParams['lang'] = lang;

      // Use the correct endpoint with /location/ prefix
      final uri = Uri.parse('$baseUrl/location/regions').replace(queryParameters: queryParams);
      print('📍 [API] Request URL: $uri');
      
      final response = await http.get(uri, headers: headers);
      print('✅ [API] Get regions response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        return {
          'success': false,
          'error': 'Failed to fetch regions',
        };
      }
    } catch (e) {
      print('❌ [API] Error fetching regions: $e');
      return {
        'success': false,
        'error': e.toString(),
      };
    }
  }
  
  // Get service groups for a subcategory
  // Get service groups by subcategory ID
  Future<Map<String, dynamic>> getServiceGroupsBySubcategory(String subcategoryId) async {
    try {
      print('🔄 [API] Fetching service groups for subcategory: $subcategoryId');
      
      final uri = Uri.parse('$baseUrl/servicegroups/by-subcategory/$subcategoryId');
      print('🔗 [API] URL: $uri');
      
      final response = await http.get(
        uri,
        headers: headers,
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Get service groups response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? 'Failed to get service groups'
        };
      }
    } catch (e) {
      print('❌ [API] Get service groups error: ${e.toString()}');
      return {'success': false, 'error': 'Network error: ${e.toString()}'};
    }
  }
  
  // Legacy method for backward compatibility
  Future<Map<String, dynamic>> getServiceGroups({String? subcategoryId}) async {
    if (subcategoryId != null) {
      return getServiceGroupsBySubcategory(subcategoryId);
    }
    
    try {
      print('🔄 [API] Fetching all service groups');
      
      Map<String, String> queryParams = {'lang': 'ru'};
      
      final uri = Uri.parse('$baseUrl/service-groups').replace(
        queryParameters: queryParams
      );
      print('🔗 [API] URL: $uri');
      
      final response = await http.get(
        uri,
        headers: headers,
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Get service groups response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        return {
          'success': false,
          'error': 'Failed to fetch service groups',
        };
      }
    } catch (e) {
      print('❌ [API] Error fetching service groups: $e');
      return {
        'success': false,
        'error': e.toString(),
      };
    }
  }

  // Get All Categories
  Future<Map<String, dynamic>> getCategories() async {
    try {
      print('🔄 [API] Fetching all categories');
      
      // Add language parameter using current app language
      final uri = Uri.parse('$baseUrl/categories').replace(
        queryParameters: {'lang': currentLanguage}
      );
      print('🔗 [API] URL: $uri (language: $currentLanguage)');
      
      final response = await http.get(
        uri,
        headers: headers,
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Get categories response status: ${response.statusCode}');
      print('✅ [API] Get categories response body: ${response.body}');
      
      if (response.statusCode == 200) {
        try {
          final List<dynamic> data = jsonDecode(response.body); // Direct array from simple endpoint
          return {
            'success': true,
            'data': data,
          };
        } catch (e) {
          return {
            'success': false,
            'error': 'Invalid response format from server'
          };
        }
      } else {
        return {
          'success': false,
          'error': 'Failed to fetch categories'
        };
      }
    } catch (e) {
      print('❌ [API] Get categories error: ${e.toString()}');
      return {'success': false, 'error': 'Network error: ${e.toString()}'};
    }
  }

  // Get Category Details with Subcategories and Service Groups
  Future<Map<String, dynamic>> getCategoryDetails(String categoryId) async {
    try {
      print('🔄 [API] Fetching category details for: $categoryId');
      
      // Add language parameter
      final uri = Uri.parse('$baseUrl/categories/$categoryId').replace(
        queryParameters: {'lang': 'ru'}
      );
      print('🔗 [API] URL: $uri');
      
      final response = await http.get(
        uri,
        headers: headers,
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Get category details response status: ${response.statusCode}');
      print('✅ [API] Get category details response body: ${response.body}');
      
      if (response.statusCode == 200) {
        try {
          final data = jsonDecode(response.body);
          return {
            'success': true,
            'data': data,
          };
        } catch (e) {
          return {
            'success': false,
            'error': 'Invalid response format from server'
          };
        }
      } else {
        return {
          'success': false,
          'error': 'Failed to fetch category details'
        };
      }
    } catch (e) {
      print('❌ [API] Get category details error: ${e.toString()}');
      return {'success': false, 'error': 'Network error: ${e.toString()}'};
    }
  }

  // Get User's Favorites
  Future<Map<String, dynamic>> getUserFavorites({
    int page = 1,
    int limit = 10,
  }) async {
    try {
      print('🔄 [API] Fetching user favorites');
      
      // Build query parameters
      final queryParams = <String, String>{};
      queryParams['page'] = page.toString();
      queryParams['limit'] = limit.toString();
      
      final uri = Uri.parse('$baseUrl/favorites/services').replace(queryParameters: queryParams);
      print('🔗 [API] Full favorites URL: $uri');
      
      final response = await http.get(
        uri,
        headers: headers,
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Get favorites response status: ${response.statusCode}');
      print('✅ [API] Get favorites response body: ${response.body}');

      if (response.statusCode == 200) {
        try {
          final data = jsonDecode(response.body);
          return {
            'success': true,
            'data': data,
          };
        } catch (e) {
          return {
            'success': false,
            'error': 'Invalid response format from server'
          };
        }
      } else if (response.statusCode == 404) {
        return {
          'success': false,
          'error': 'Favorites feature is not available yet on the server'
        };
      } else {
        try {
          final data = jsonDecode(response.body);
          return {
            'success': false,
            'error': data['message'] ?? data['error'] ?? 'Failed to fetch favorites'
          };
        } catch (e) {
          // Handle HTML error responses
          if (response.body.contains('Cannot GET')) {
            return {
              'success': false,
              'error': 'Favorites feature is not implemented on the server yet'
            };
          }
          return {
            'success': false,
            'error': 'Server error: ${response.statusCode}'
          };
        }
      }
    } catch (e) {
      print('❌ [API] Get favorites error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running on port 10001.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Get current user's services
  Future<Map<String, dynamic>> getMyServices() async {
    try {
      print('🔍 [API] Fetching my services...');
      
      final response = await http.get(
        Uri.parse(addLanguageParam('$baseUrl/services/my')),
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] My services response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? data['error'] ?? 'Failed to fetch my services'
        };
      }
    } catch (e) {
      print('❌ [API] My services error: ${e.toString()}');
      return {'success': false, 'error': 'Error fetching services: ${e.toString()}'};
    }
  }

  // Get Services by Service Group ID
  Future<Map<String, dynamic>> getServicesByGroupId(String serviceGroupId, {
    int page = 1,
    int limit = 20,
    String? cityId,
  }) async {
    try {
      print('🔄 [API] Fetching services by group ID: $serviceGroupId, cityId: $cityId');

      // Build query parameters
      final queryParams = <String, String>{};
      queryParams['serviceGroupId'] = serviceGroupId;
      queryParams['page'] = page.toString();
      queryParams['limit'] = limit.toString();
      if (cityId != null && cityId.isNotEmpty) {
        // Only use cityId, no regionId needed
        queryParams['cityId'] = cityId;
      }
      
      final uri = Uri.parse('$baseUrl/services').replace(queryParameters: queryParams);
      print('🔗 [API] Full services by group URL: $uri');
      
      final response = await http.get(
        uri,
        headers: headers,
      ).timeout(
        Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Services by group response status: ${response.statusCode}');
      print('✅ [API] Services by group response body: ${response.body}');
      
      if (response.statusCode == 200) {
        try {
          final data = jsonDecode(response.body);
          return {
            'success': true,
            'data': data,
          };
        } catch (e) {
          return {
            'success': false,
            'error': 'Invalid response format from server'
          };
        }
      } else if (response.statusCode == 401) {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Unauthorized: Token missing'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? data['error'] ?? 'Failed to fetch services by group'
        };
      }
    } catch (e) {
      print('❌ [API] Services by group fetch error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Create Service with Images (Multipart Form Data)
  Future<Map<String, dynamic>> createServiceWithImages({
    required Map<String, dynamic> serviceData,
    required List<File> images,
  }) async {
    try {
      print('🔄 [API] Creating service with images...');
      print('🔗 [API] URL: $baseUrl/services');
      print('📤 [API] Service data: ${jsonEncode(serviceData)}');
      print('📤 [API] Images count: ${images.length}');

      // Create multipart request
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/services'),
      );

      // Add headers (excluding Content-Type as it will be set automatically)
      final authHeaders = headers;
      authHeaders.remove('Content-Type'); // Remove to let http set it automatically
      request.headers.addAll(authHeaders);

      // Add form fields
      serviceData.forEach((key, value) {
        if (value != null) {
          if (value is List) {
            // Handle arrays (like languages, skills, etc.)
            for (int i = 0; i < value.length; i++) {
              request.fields['${key}[$i]'] = value[i].toString();
            }
          } else {
            request.fields[key] = value.toString();
          }
        }
      });

      // Add image files
      for (int i = 0; i < images.length; i++) {
        if (await images[i].exists()) {
          final multipartFile = await http.MultipartFile.fromPath(
            'images', // Field name that matches backend expectation
            images[i].path,
            filename: 'image_$i.jpg',
          );
          request.files.add(multipartFile);
          print('📎 [API] Added image: ${images[i].path}');
        }
      }

      print('📤 [API] Form fields: ${request.fields}');
      print('📎 [API] Files count: ${request.files.length}');

      // Send request
      final streamedResponse = await request.send().timeout(
        Duration(seconds: 60),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      // Convert streamed response to regular response
      final response = await http.Response.fromStream(streamedResponse);

      print('✅ [API] Create service with images response status: ${response.statusCode}');
      print('✅ [API] Create service with images response body: ${response.body}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
          'message': 'Service created successfully with images'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? data['error'] ?? 'Failed to create service with images'
        };
      }
    } catch (e) {
      print('❌ [API] Create service with images error: ${e.toString()}');
      if (e.toString().contains('timeout')) {
        return {'success': false, 'error': 'Connection timeout. Please check your internet connection and try again.'};
      } else if (e.toString().contains('SocketException')) {
        return {'success': false, 'error': 'Cannot connect to server. Please check if the server is running.'};
      } else {
        return {'success': false, 'error': 'Network error: ${e.toString()}'};
      }
    }
  }

  // Review API Methods
  
  // Get reviews for a service
  Future<Map<String, dynamic>> getReviewsForService(String serviceId) async {
    try {
      print('🔄 [API] Fetching reviews for service: $serviceId');
      
      final response = await http.get(
        Uri.parse('$baseUrl/reviews?serviceId=$serviceId'),
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Reviews response status: ${response.statusCode}');
      print('📊 [API] Reviews response body: ${response.body}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? data['error'] ?? 'Failed to fetch reviews'
        };
      }
    } catch (e) {
      print('❌ [API] Reviews fetch error: ${e.toString()}');
      return {'success': false, 'error': 'Error fetching reviews: ${e.toString()}'};
    }
  }

  // Add a review for a service
  Future<Map<String, dynamic>> addReview({
    required String serviceId,
    required int rating,
    String? comment,
  }) async {
    try {
      print('🔄 [API] Adding review for service: $serviceId');
      
      final body = {
        'serviceId': serviceId,
        'rating': rating,
        if (comment != null && comment.isNotEmpty) 'comment': comment,
      };

      final response = await http.post(
        Uri.parse('$baseUrl/reviews'),
        headers: headers,
        body: jsonEncode(body),
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Add review response status: ${response.statusCode}');
      print('✅ [API] Add review response body: ${response.body}');
      
      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data['review'],
          'message': data['message'] ?? 'Review submitted successfully'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? data['message'] ?? 'Failed to submit review'
        };
      }
    } catch (e) {
      print('❌ [API] Add review error: ${e.toString()}');
      return {'success': false, 'error': 'Error submitting review: ${e.toString()}'};
    }
  }

  // Delete a review (if user is owner or admin)
  Future<Map<String, dynamic>> deleteReview(String reviewId) async {
    try {
      print('🔄 [API] Deleting review: $reviewId');
      
      final response = await http.delete(
        Uri.parse('$baseUrl/reviews/$reviewId'),
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Delete review response status: ${response.statusCode}');
      
      if (response.statusCode == 200 || response.statusCode == 204) {
        return {
          'success': true,
          'message': 'Review deleted successfully'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? data['error'] ?? 'Failed to delete review'
        };
      }
    } catch (e) {
      print('❌ [API] Delete review error: ${e.toString()}');
      return {'success': false, 'error': 'Error deleting review: ${e.toString()}'};
    }
  }

  // Chat API Methods
  
  // Get my chats list
  Future<Map<String, dynamic>> getMyChats() async {
    try {
      print('🔄 [API] Fetching my chats...');
      print('🔑 [API] Using headers: $headers');
      print('🌐 [API] Request URL: $baseUrl/chat');
      
      final response = await http.get(
        Uri.parse('$baseUrl/chat'),
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Chats response status: ${response.statusCode}');
      print('📊 [API] Chats response body: ${response.body}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // API returns array directly, so wrap it in our expected format
        if (data is List) {
          return {
            'success': true,
            'data': data,
          };
        } else {
          // If it's already an object with data property
          return {
            'success': true,
            'data': data,
          };
        }
      } else {
        final errorBody = jsonDecode(response.body);
        return {
          'success': false,
          'error': errorBody['message'] ?? errorBody['error'] ?? 'Failed to fetch chats'
        };
      }
    } catch (e) {
      print('❌ [API] Chats fetch error: ${e.toString()}');
      return {'success': false, 'error': 'Error fetching chats: ${e.toString()}'};
    }
  }

  // Start a chat with another user
  Future<Map<String, dynamic>> startChat(String targetUserId) async {
    try {
      print('🔄 [API] Starting chat with user: $targetUserId');
      
      final body = {
        'targetUserId': targetUserId,
      };

      final response = await http.post(
        Uri.parse('$baseUrl/chat/start'),
        headers: headers,
        body: jsonEncode(body),
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Start chat response status: ${response.statusCode}');
      print('✅ [API] Start chat response body: ${response.body}');
      
      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
          'message': 'Chat started successfully'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? data['message'] ?? 'Failed to start chat'
        };
      }
    } catch (e) {
      print('❌ [API] Start chat error: ${e.toString()}');
      return {'success': false, 'error': 'Error starting chat: ${e.toString()}'};
    }
  }

  // Get chat messages
  Future<Map<String, dynamic>> getChatMessages(String chatId) async {
    try {
      print('🔄 [API] Fetching messages for chat: $chatId');
      
      final response = await http.get(
        Uri.parse('$baseUrl/chat/$chatId/messages'),
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Chat messages response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['message'] ?? data['error'] ?? 'Failed to fetch messages'
        };
      }
    } catch (e) {
      print('❌ [API] Chat messages fetch error: ${e.toString()}');
      return {'success': false, 'error': 'Error fetching messages: ${e.toString()}'};
    }
  }

  // Send a message
  Future<Map<String, dynamic>> sendMessage(String chatId, String content) async {
    try {
      print('🔄 [API] Sending message to chat: $chatId');
      
      final body = {
        'content': content,
      };

      final response = await http.post(
        Uri.parse('$baseUrl/chat/$chatId/messages'),
        headers: headers,
        body: jsonEncode(body),
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Send message response status: ${response.statusCode}');
      
      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
          'message': 'Message sent successfully'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? data['message'] ?? 'Failed to send message'
        };
      }
    } catch (e) {
      print('❌ [API] Send message error: ${e.toString()}');
      return {'success': false, 'error': 'Error sending message: ${e.toString()}'};
    }
  }

  // Mark chat as read
  Future<Map<String, dynamic>> markChatAsRead(String chatId) async {
    try {
      print('🔄 [API] Marking chat as read: $chatId');
      
      final response = await http.post(
        Uri.parse('$baseUrl/chat/$chatId/mark-read'),
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );

      print('✅ [API] Mark read response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'message': data['message'] ?? 'Chat marked as read'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? data['message'] ?? 'Failed to mark chat as read'
        };
      }
    } catch (e) {
      print('❌ [API] Mark read error: ${e.toString()}');
      return {'success': false, 'error': 'Error marking chat as read: ${e.toString()}'};
    }
  }

  // Get user data from storage
  Map<String, dynamic>? getUserData() {
    try {
      final userDataString = storage.read('user_data');
      if (userDataString != null) {
        return jsonDecode(userDataString);
      }
      return null;
    } catch (e) {
      print('❌ [API] Error reading user data: $e');
      return null;
    }
  }

  // Update user data in storage
  void updateUserData(Map<String, dynamic> userData) {
    try {
      storage.write('user_data', jsonEncode(userData));
    } catch (e) {
      print('❌ [API] Error updating user data: $e');
    }
  }

  // Update user profile
  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> profileData, String? imagePath) async {
    try {
      print('🔄 [API] Updating user profile...');
      
      // Check if we need to send multipart (with image) or JSON
      if (imagePath != null && imagePath.isNotEmpty && !imagePath.startsWith('http')) {
        // Use multipart form data when image is included
        var request = http.MultipartRequest('PATCH', Uri.parse('$baseUrl/users/me'));
        
        // Add headers
        final token = storage.read(authToken);
        if (token != null) {
          request.headers['Authorization'] = 'Bearer $token';
        }
        
        // Add form fields
        profileData.forEach((key, value) {
          if (value != null && value.toString().isNotEmpty) {
            request.fields[key] = value.toString();
          }
        });
        
        // Add image
        final file = File(imagePath);
        if (await file.exists()) {
          request.files.add(await http.MultipartFile.fromPath('avatar', imagePath));
        }
        
        final streamedResponse = await request.send();
        final response = await http.Response.fromStream(streamedResponse);
        
        print('✅ [API] Update profile response status: ${response.statusCode}');
        
        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          return {
            'success': true,
            'data': data,
            'message': 'Profile updated successfully'
          };
        } else {
          final data = jsonDecode(response.body);
          return {
            'success': false,
            'error': data['error'] ?? 'Failed to update profile'
          };
        }
      } else {
        // Use JSON when no image
        final response = await http.patch(
          Uri.parse('$baseUrl/users/me'),
          headers: headers,
          body: jsonEncode(profileData),
        ).timeout(
          Duration(seconds: 30),
          onTimeout: () {
            throw Exception('Request timeout - server took too long to respond');
          },
        );
        
        print('✅ [API] Update profile response status: ${response.statusCode}');
        
        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          return {
            'success': true,
            'data': data,
            'message': 'Profile updated successfully'
          };
        } else {
          final data = jsonDecode(response.body);
          return {
            'success': false,
            'error': data['error'] ?? 'Failed to update profile'
          };
        }
      }
    } catch (e) {
      print('❌ [API] Update profile error: ${e.toString()}');
      return {'success': false, 'error': 'Error updating profile: ${e.toString()}'};
    }
  }

  // Get purchased tariffs
  Future<Map<String, dynamic>> getPurchasedTariffs() async {
    try {
      print('🔄 [API] Fetching purchased tariffs...');
      
      final response = await http.get(
        Uri.parse('$baseUrl/purchased/tariffs'),
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Tariffs response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Failed to fetch tariffs'
        };
      }
    } catch (e) {
      print('❌ [API] Fetch tariffs error: ${e.toString()}');
      return {'success': false, 'error': 'Error fetching tariffs: ${e.toString()}'};
    }
  }

  // Promote service
  Future<Map<String, dynamic>> promoteService(String serviceId, int tariffId) async {
    try {
      print('🔄 [API] Promoting service $serviceId with tariff $tariffId...');
      
      final body = {
        'tariffId': tariffId,
      };
      
      final response = await http.post(
        Uri.parse('$baseUrl/services/$serviceId/promote'),
        headers: headers,
        body: jsonEncode(body),
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Promote service response status: ${response.statusCode}');
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'message': data['message'] ?? 'Service promoted successfully'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Failed to promote service'
        };
      }
    } catch (e) {
      print('❌ [API] Promote service error: ${e.toString()}');
      return {'success': false, 'error': 'Error promoting service: ${e.toString()}'};
    }
  }

  // Get wallet balance
  Future<Map<String, dynamic>> getWallet() async {
    try {
      print('🔄 [API] Fetching wallet...');
      
      final response = await http.get(
        Uri.parse('$baseUrl/wallet'),
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Wallet response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Failed to fetch wallet'
        };
      }
    } catch (e) {
      print('❌ [API] Fetch wallet error: ${e.toString()}');
      return {'success': false, 'error': 'Error fetching wallet: ${e.toString()}'};
    }
  }

  // Top up wallet
  Future<Map<String, dynamic>> topUpWallet(int amount, String paymentMethodId) async {
    try {
      print('🔄 [API] Topping up wallet with amount: $amount...');
      
      final body = {
        'amount': amount,
        'paymentMethodId': paymentMethodId,
      };
      
      final response = await http.post(
        Uri.parse('$baseUrl/wallet/top-up'),
        headers: headers,
        body: jsonEncode(body),
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Top up response status: ${response.statusCode}');
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Failed to top up wallet'
        };
      }
    } catch (e) {
      print('❌ [API] Top up error: ${e.toString()}');
      return {'success': false, 'error': 'Error topping up wallet: ${e.toString()}'};
    }
  }

  // Get payment methods
  Future<Map<String, dynamic>> getPaymentMethods() async {
    try {
      print('🔄 [API] Fetching payment methods...');
      
      final response = await http.get(
        Uri.parse('$baseUrl/wallet/payment-methods'),
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Payment methods response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Failed to fetch payment methods'
        };
      }
    } catch (e) {
      print('❌ [API] Fetch payment methods error: ${e.toString()}');
      return {'success': false, 'error': 'Error fetching payment methods: ${e.toString()}'};
    }
  }

  // Add payment method
  Future<Map<String, dynamic>> addPaymentMethod(String cardNumber, String cardHolder, String expiryDate, String cvv) async {
    try {
      print('🔄 [API] Adding payment method...');
      
      final body = {
        'cardNumber': cardNumber,
        'cardHolder': cardHolder,
        'expiryDate': expiryDate,
        'cvv': cvv,
      };
      
      final response = await http.post(
        Uri.parse('$baseUrl/wallet/payment-methods'),
        headers: headers,
        body: jsonEncode(body),
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Add payment method response status: ${response.statusCode}');
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Failed to add payment method'
        };
      }
    } catch (e) {
      print('❌ [API] Add payment method error: ${e.toString()}');
      return {'success': false, 'error': 'Error adding payment method: ${e.toString()}'};
    }
  }

  // Delete payment method
  Future<Map<String, dynamic>> deletePaymentMethod(String methodId) async {
    try {
      print('🔄 [API] Deleting payment method: $methodId...');
      
      final response = await http.delete(
        Uri.parse('$baseUrl/wallet/payment-methods/$methodId'),
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Delete payment method response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'message': data['message'] ?? 'Payment method deleted'
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Failed to delete payment method'
        };
      }
    } catch (e) {
      print('❌ [API] Delete payment method error: ${e.toString()}');
      return {'success': false, 'error': 'Error deleting payment method: ${e.toString()}'};
    }
  }

  // Get transaction history
  Future<Map<String, dynamic>> getTransactionHistory() async {
    try {
      print('🔄 [API] Fetching transaction history...');
      
      final response = await http.get(
        Uri.parse('$baseUrl/wallet/transactions'),
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Transaction history response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Failed to fetch transaction history'
        };
      }
    } catch (e) {
      print('❌ [API] Fetch transaction history error: ${e.toString()}');
      return {'success': false, 'error': 'Error fetching transaction history: ${e.toString()}'};
    }
  }

  // Get promoted services
  Future<Map<String, dynamic>> getPromotions({
    int page = 1,
    int limit = 20,
    String? categoryId,
    String? cityId,
    String? subcategoryId,
  }) async {
    try {
      print('🔄 [API] Fetching promoted services...');
      
      // Build query parameters
      final queryParams = {
        'page': page.toString(),
        'limit': limit.toString(),
        if (categoryId != null) 'categoryId': categoryId,
        if (cityId != null) 'cityId': cityId,
        if (subcategoryId != null) 'subcategoryId': subcategoryId,
      };
      
      final uri = Uri.parse('$baseUrl/promotions').replace(queryParameters: queryParams);
      
      final response = await http.get(
        uri,
        headers: headers,
      ).timeout(
        Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Request timeout - server took too long to respond');
        },
      );
      
      print('✅ [API] Promotions response status: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          'success': true,
          'data': data,
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          'success': false,
          'error': data['error'] ?? 'Failed to fetch promotions'
        };
      }
    } catch (e) {
      print('❌ [API] Fetch promotions error: ${e.toString()}');
      return {'success': false, 'error': 'Error fetching promotions: ${e.toString()}'};
    }
  }
}