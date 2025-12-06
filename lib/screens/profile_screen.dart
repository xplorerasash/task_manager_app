import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  static const routeName = '/profile';
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          CircleAvatar(radius: 40, child: Text(auth.user?.name?.substring(0,1).toUpperCase() ?? 'U')),
          const SizedBox(height: 12),
          Text(auth.user?.name ?? 'No name', style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 6),
          Text(auth.user?.email ?? 'No email'),
          const SizedBox(height: 12),
          ElevatedButton(onPressed: () => auth.fetchProfile(), child: const Text('Refresh Profile')),
        ]),
      ),
    );
  }
}
