import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: email, decoration: const InputDecoration(labelText: 'Email')),
          const SizedBox(height: 8),
          TextField(controller: password, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
          const SizedBox(height: 16),
          auth.loading ? const CircularProgressIndicator() : ElevatedButton(
            onPressed: () async {
              final res = await auth.login(email.text.trim(), password.text.trim());
              if (res['status'] == 'success') {
                // goto home
                Navigator.pushReplacementNamed(context, HomeScreen.routeName);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'] ?? 'Login failed')));
              }
            },
            child: const Text('Login'),
          ),
          TextButton(onPressed: () => Navigator.pushNamed(context, RegisterScreen.routeName), child: const Text('Register'))
        ]),
      ),
    );
  }
}
