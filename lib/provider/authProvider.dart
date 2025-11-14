import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthProvider extends ChangeNotifier {
  final SupabaseClient supabase = Supabase.instance.client;
  bool isLoading = false;

  Future<String?> signUp(String email, String password) async {
    isLoading = false;
    try {
      final response = await supabase.auth.signUp(
        password: password,
        email: email,
      );
      if (response.user == null) {
        return null;
      }
    } catch (e) {
      return e.toString();
    }
    notifyListeners();
  }

  Future<String?> signIn(String email, String password) async {
    try {
      final respose = await supabase.auth.signInWithPassword(
        password: password,
        email: email,
      );
      if (respose.user == null) {
        return null;
      }
    } catch (e) {
      return e.toString();
    }
  }
}
