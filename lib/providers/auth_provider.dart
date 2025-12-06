import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/network_caller.dart';
import '../data/urls.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? user;
  bool loading = false;

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    loading = true;
    notifyListeners();

    final res = await NetworkCaller.post(Urls.login, {'email': email, 'password': password}, withToken: false);

    loading = false;
    if (res['status'] == 'success') {
      String token = res['token'] ?? res['data']?['token'] ?? '';
      if (token.isNotEmpty) {
        await saveToken(token);
      }
      // optionally fetch profile
      final profileRes = await NetworkCaller.get(Urls.profile);
      if (profileRes['status'] == 'success') {
        user = UserModel.fromJson(profileRes['data']);
      }
    }
    notifyListeners();
    return res;
  }

  Future<Map<String, dynamic>> register(String name, String email, String password) async {
    loading = true;
    notifyListeners();

    final res = await NetworkCaller.post(Urls.registration, {'name': name, 'email': email, 'password': password}, withToken: false);

    loading = false;
    notifyListeners();
    return res;
  }

  Future<void> logout() async {
    await removeToken();
    user = null;
    notifyListeners();
  }

  Future<void> fetchProfile() async {
    final res = await NetworkCaller.get(Urls.profile);
    if (res['status'] == 'success') {
      user = UserModel.fromJson(res['data']);
      notifyListeners();
    }
  }
}
