import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';

class UserService {
  static const String apiUrl = 'https://jsonplaceholder.typicode.com/users';
  
  static List<User>? _cachedUsers;
  static DateTime? _lastFetchTime;
  static const Duration _cacheTimeout = Duration(minutes: 5);

  Future<List<User>> fetchUsers({bool forceRefresh = false}) async {
    // Check if we have cached data that's still valid
    if (!forceRefresh && 
        _cachedUsers != null && 
        _lastFetchTime != null && 
        DateTime.now().difference(_lastFetchTime!) < _cacheTimeout) {
      return _cachedUsers!;
    }

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Request timeout. Please check your internet connection.');
        },
      );

      if (response.statusCode == 200) {
        try {
          final List<dynamic> jsonData = json.decode(response.body);
          if (jsonData.isEmpty) {
            throw Exception('No user data available.');
          }
          
          final users = jsonData.map((json) => User.fromJson(json)).toList();
          
          // Cache the successful response
          _cachedUsers = users;
          _lastFetchTime = DateTime.now();
          
          return users;
        } catch (e) {
          throw Exception('Invalid data format received from server.');
        }
      } else if (response.statusCode == 404) {
        throw Exception('Users endpoint not found. Please try again later.');
      } else if (response.statusCode == 500) {
        throw Exception('Server error. Please try again later.');
      } else if (response.statusCode == 503) {
        throw Exception('Service unavailable. Please try again later.');
      } else {
        throw Exception('Failed to load users (Error ${response.statusCode}).');
      }
    } on http.ClientException {
      throw Exception('Network error. Please check your internet connection.');
    } catch (e) {
      if (e.toString().contains('timeout')) {
        throw Exception('Request timeout. Please check your internet connection.');
      }
      throw Exception('Failed to load users: ${e.toString()}');
    }
  }

  // Method to clear cache if needed
  static void clearCache() {
    _cachedUsers = null;
    _lastFetchTime = null;
  }
}

