import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'task/task_list_screen.dart';
import 'profile_screen.dart';
import 'task/task_create_screen.dart';

class HomeScreen extends StatefulWidget {
  static const routeName = '/home';
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  final pages = [const TaskListScreen(), const Center(child: Text('Calendar - optional')), const ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Manager'),
        actions: [
          IconButton(onPressed: () async {
            await auth.logout();
            Navigator.pushReplacementNamed(context, '/login');
          }, icon: const Icon(Icons.logout))
        ],
      ),
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Calendar'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      floatingActionButton: _index == 0 ? FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, TaskCreateScreen.routeName),
        child: const Icon(Icons.add),
      ) : null,
    );
  }
}
