import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/task_model.dart';
import '../../providers/task_provider.dart';

class TaskCreateScreen extends StatefulWidget {
  static const routeName = '/task-create';
  const TaskCreateScreen({super.key});
  @override
  State<TaskCreateScreen> createState() => _TaskCreateScreenState();
}
class _TaskCreateScreenState extends State<TaskCreateScreen> {
  final title = TextEditingController();
  final desc = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<TaskProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Create Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: title, decoration: const InputDecoration(labelText: 'Title')),
          TextField(controller: desc, decoration: const InputDecoration(labelText: 'Description')),
          const SizedBox(height: 12),
          loading ? const CircularProgressIndicator() : ElevatedButton(
            onPressed: () async {
              setState(() => loading = true);
              final t = TaskModel(title: title.text.trim(), description: desc.text.trim());
              final res = await prov.createTask(t);
              setState(() => loading = false);
              if (res['status'] == 'success') {
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'] ?? 'Create failed')));
              }
            },
            child: const Text('Create'),
          )
        ]),
      ),
    );
  }
}
