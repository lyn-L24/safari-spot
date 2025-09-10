import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// set baseUrl to your backend (use ngrok or 10.0.2.2 for emulator)
const String BASE_URL = 'http://10.0.2.2:8000/api';// change when testing

class ApiService {
  static Future<Map<String,dynamic>> register(String name, String email, String password, String passwordConfirm) async {
    final resp = await http.post(Uri.parse('$BASE_URL/register'),
      headers: {'Accept':'application/json','Content-Type':'application/json'},
      body: jsonEncode({'name':name,'email':email,'password':password,'password_confirmation':passwordConfirm})
    );
    return _process(resp);
  }

  static Future<Map<String,dynamic>> login(String email, String password) async {
    final resp = await http.post(Uri.parse('$BASE_URL/login'),
      headers: {'Accept':'application/json','Content-Type':'application/json'},
      body: jsonEncode({'email':email,'password':password})
    );
    final data = _process(resp);
    if (resp.statusCode == 200 && data['token'] != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', data['token']);
      await prefs.setString('user', jsonEncode(data['user']));
      await prefs.setBool('isLoggedIn', true);
    }
    return data;
  }

  static Future<Map<String,dynamic>> getUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    final resp = await http.get(Uri.parse('$BASE_URL/user'),
      headers: {'Accept':'application/json', if (token!=null) 'Authorization':'Bearer $token'}
    );
    return _process(resp);
  }

  static Future<Map<String,dynamic>> logout() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    final resp = await http.post(Uri.parse('$BASE_URL/logout'),
      headers: {'Accept':'application/json', if (token!=null) 'Authorization':'Bearer $token'}
    );
    await prefs.clear();
    return _process(resp);
  }

  static Map<String,dynamic> _process(http.Response r) {
    try {
      final body = r.body.isNotEmpty ? jsonDecode(r.body) : {};
      return body;
    } catch (e) {
      return {'message':'Invalid response','status': r.statusCode};
    }
  }
}
