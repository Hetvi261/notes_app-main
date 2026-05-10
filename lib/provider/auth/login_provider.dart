import 'package:flutter/material.dart';
import 'package:notes_app/services/auth_service.dart';

class LoginProvider extends ChangeNotifier {
  LoginProvider(this._authService);

  final AuthService _authService;

  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;
  bool obscureText = true;

  void obscureTextToggle() {
    obscureText = !obscureText;
    notifyListeners();
  }

  GlobalKey<FormState> get formKey => _formKey;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    if (!_formKey.currentState!.validate()) return;

    isLoading = true;
    notifyListeners();
    await _authService.signInWithEmailAndPassword(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );
    isLoading = false;
    notifyListeners();
  }

}
