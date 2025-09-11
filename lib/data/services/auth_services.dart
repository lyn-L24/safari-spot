import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'dart:html' as html;
import 'dart:typed_data';
import 'package:http_parser/http_parser.dart';
import '../models/user.dart';

class AuthService {
  static const String baseUrl = 'http://localhost:8000/api';

  // Register a new user with photo upload
  static Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required Uint8List userPhoto,
    String? userPhotoName,
  }) async {
    try {
      var uri = Uri.parse('$baseUrl/register');
      var request = http.MultipartRequest('POST', uri)
        ..fields['name'] = name
        ..fields['email'] = email
        ..fields['password'] = password
        ..fields['password_confirmation'] = passwordConfirmation;

      // Platform specific photo handling
      if (kIsWeb) {
        // Web platform - userPhoto is Uint8List
        request.files.add(
          http.MultipartFile.fromBytes(
            'user_photo',
            userPhoto,
            filename: userPhotoName ?? 'photo.jpg',
            contentType: MediaType('image', 'jpeg'),
          ),
        );
      } else {
        // Mobile platform - userPhoto is File
        var photoFile = await http.MultipartFile.fromPath(
          'user_photo',
          (userPhoto as dynamic).path,
          contentType: MediaType('image', 'jpeg'),
        );
        request.files.add(photoFile);
      }

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        await _saveAuthData(data['token'], data['user']);
        return {'success': true, 'data': data};
      } else {
        final error = jsonDecode(response.body);
        return {
          'success': false,
          'message': error['message'] ?? 'Registration failed'
        };
      }
    } catch (e) {
      print('Registration error: $e');
      return {'success': false, 'message': 'Network error occurred'};
    }
  }

  // Login a user
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        await _saveAuthData(data['token'], data['user']);
        return {'success': true, 'data': data};
      } else {
        final error = jsonDecode(response.body);
        return {
          'success': false,
          'message': error['message'] ?? 'Login failed'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error occurred'};
    }
  }

  // Check if the user has ANY of the allowed roles
  static Future<bool> hasAnyRole(List<String> allowedRoles) async {
    final roles = await getUserRoles();
    for (final allowed in allowedRoles) {
      if (roles.map((r) => r.toLowerCase()).contains(allowed.toLowerCase())) {
        return true;
      }
    }
    return false;
  }

  // Save token and user data
  static Future<void> _saveAuthData(
      String token, Map<String, dynamic> user) async {
    if (kIsWeb) {
      html.window.localStorage['token'] = token;
      html.window.localStorage['user'] = jsonEncode(user);
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', token);
      await prefs.setString('user', jsonEncode(user));
    }
  }

  // Logout a user
  static Future<void> logout() async {
    try {
      final token = await getToken();
      if (token != null) {
        await http.post(
          Uri.parse('$baseUrl/logout'),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        );
      }
    } finally {
      await _clearAuthData();
    }
  }

  // Clear token and user data
  static Future<void> _clearAuthData() async {
    if (kIsWeb) {
      html.window.localStorage.remove('token');
      html.window.localStorage.remove('user');
    } else {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('token');
      await prefs.remove('user');
    }
  }

  // Get the current user's token
  static Future<String?> getToken() async {
    if (kIsWeb) {
      return html.window.localStorage['token'];
    } else {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString('token');
    }
  }

  // Get current user data
  static Future<Map<String, dynamic>?> getCurrentUser() async {
    try {
      String? userStr;
      if (kIsWeb) {
        userStr = html.window.localStorage['user'];
      } else {
        final prefs = await SharedPreferences.getInstance();
        userStr = prefs.getString('user');
      }

      if (userStr == null) return null;

      final userData = jsonDecode(userStr);

      // Add a photo URL method directly to the user data
      userData['photoUrl'] = _getPhotoUrl(userData['user_photo']);

      return userData;
    } catch (e) {
      print('Error getting current user: $e');
      return null;
    }
  }

  // Construct the photo URL
  static String? _getPhotoUrl(String? photo) {
    if (photo == null || photo.isEmpty) return null;

    const baseUrl = 'http://localhost:8000/storage/';

    // If photo is already a full URL, return it
    if (photo.startsWith('http')) return photo;

    // Combine base URL with photo path
    return baseUrl + photo;
  }

  // Check if the user has a specific role
  static Future<bool> hasRole(String roleName) async {
    final user = await getCurrentUser();
    return user?['role']?['name']?.toLowerCase() == roleName.toLowerCase();
  }

  // Get all user roles
  static Future<List<String>> getUserRoles() async {
    try {
      String? userString;

      // Get stored user data
      if (kIsWeb) {
        userString = html.window.localStorage['user'];
      } else {
        final prefs = await SharedPreferences.getInstance();
        userString = prefs.getString('user');
      }

      if (userString == null) return [];

      // Parse the user data
      final Map<String, dynamic> userData = jsonDecode(userString);

      // Access the role from the user data structure
      // Assuming the structure is: {"role": {"name": "Admin"}}
      if (userData.containsKey('role') && userData['role'] is Map) {
        final roleName = userData['role']['slug']?.toString();
        print('>>>>>User is: $roleName');
        return roleName != null ? [roleName] : [];
      }

      return [];
    } catch (e) {
      print('Error getting user roles: $e');
      return [];
    }
  }

  // Get user's photo URL
  static Future<String?> getPhotoUrl() async {
    final baseUrl = 'http://localhost:8000/storage/';

    try {
      final user = await getCurrentUser();
      final userPhoto = user?['photo'];

      if (userPhoto == null) return null;

      // If photo is a full URL, return it directly
      if (userPhoto.startsWith('http')) {
        return userPhoto;
      }

      // Combine base URL with photo path
      return baseUrl + userPhoto;
    } catch (e) {
      print('Error getting photo URL: $e');
      return null;
    }
  }

  // Fetch all users (admin-only feature)
  static Future<List<UserModel>> fetchAllUsers() async {
    final response = await http.get(
      Uri.parse('$baseUrl/user'),
      headers: {
        'Authorization': 'Bearer ${await getToken()}',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> userJson = json.decode(response.body);
      return userJson.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load users');
    }
  }

  // Admin create a new user
  static Future<bool> adminCreateUser({
    required String name,
    required String email,
    required String password,
    required int roleId,
    required Uint8List userPhoto,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse('$baseUrl/user'));

    request.headers['Authorization'] = 'Bearer ${await getToken()}';

    request.fields.addAll({
      'name': name,
      'email': email,
      'password': password,
      'role_id': roleId.toString(),
    });

    request.files.add(http.MultipartFile.fromBytes('user_photo', userPhoto,
        filename: 'profile.jpg'));

    final response = await request.send();

    if (response.statusCode == 201) {
      return true;
    } else {
      throw Exception('User creation failed');
    }
  }

  // Toggle user status
  static Future<bool> toggleUserStatus(int userId) async {
    final response = await http.patch(
      Uri.parse('$baseUrl/admin/users/$userId/toggle-status'),
      headers: {
        'Authorization': 'Bearer ${await getToken()}',
        'Content-Type': 'application/json',
      },
    );

    return response.statusCode == 200;
  }
}
