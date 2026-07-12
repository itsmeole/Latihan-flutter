// Nama : Leonard Putra Sanjaya
// Nim : 231351073

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      final user = _usernameController.text.trim();
      final pass = _passwordController.text.trim();

      final prefs = await SharedPreferences.getInstance();
      final regUsername = prefs.getString('reg_username');
      final regPassword = prefs.getString('reg_password');
      final adminPassword = prefs.getString('admin_password') ?? 'admin';

      // Login dengan user terdaftar atau admin dengan password tersimpan
      if ((regUsername != null && regPassword != null && user == regUsername && pass == regPassword) ||
          (user == 'admin' && pass == adminPassword)) {
        await prefs.setString('username', user);
        await prefs.setString('password', pass);
        if (!mounted) return;
        Navigator.of(context).pushReplacementNamed('/home');
      } else {
        if (!mounted) return;
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            content: const Text('Username atau Password salah...'),
            actions: [
              TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('OK')),
            ],
          ), // AlertDialog
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(labelText: 'Username'),
                  validator: (v) => (v == null || v.isEmpty) ? 'Enter username' : null,
                ), // TextFormField
                const SizedBox(height: 12),
                TextFormField(
                  controller: _passwordController,
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  validator: (v) => (v == null || v.isEmpty) ? 'Enter password' : null,
                ), // TextFormField
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Login'),
                ), // ElevatedButton
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.of(context).pushNamed('/register'),
                  child: const Text('Belum punya akun? Register'),
                ), // TextButton
              ],
            ), // Column
          ), // Form
        ), // Padding
      ), // Center
    ); // Scaffold
  }
}