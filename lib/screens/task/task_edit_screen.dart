import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/task_model.dart';
import '../../providers/task_provider.dart';

class TaskEditScreen extends StatefulWidget {
  static const routeName = '/task-edit';
  final TaskModel? task;
  const TaskEditScreen({super.key, this.task});
  @override
  State<TaskEditScreen> createState() => _TaskEditScreenState();
}
class _TaskEditScreenState extends State<TaskEditScreen> {
  late TextEditingController title;
  late TextEditingController desc;
  String status = 'new';
  bool loading = false;

  @override
  void initState() {
    super.initState();
    title = TextEditingController(text: widget.task?.title ?? '');
    desc = TextEditingController(text: widget.task?.description ?? '');
    status = widget.task?.status ?? 'new';
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<TaskProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Task')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: title, decoration: const InputDecoration(labelText: 'Title')),
          TextField(controller: desc, decoration: const InputDecoration(labelText: 'Description')),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: status,
            items: const [
              DropdownMenuItem(value: 'new', child: Text('New')),
              DropdownMenuItem(value: 'in_progress', child: Text('In Progress')),
              DropdownMenuItem(value: 'completed', child: Text('Completed')),
              DropdownMenuItem(value: 'canceled', child: Text('Canceled')),
            ],
            onChanged: (v) => setState(() => status = v ?? 'new'),
            decoration: const InputDecoration(labelText: 'Status'),
          ),
          const SizedBox(height: 12),
          loading ? const CircularProgressIndicator() : ElevatedButton(
            onPressed: () async {
              setState(() => loading = true);
              final t = widget.task!;
              t.title = title.text.trim();
              t.description = desc.text.trim();
              t.status = status;
              final res = await prov.updateTask(t);
              setState(() => loading = false);
              if (res['status'] == 'success') {
                Navigator.pop(context);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'] ?? 'Update failed')));
              }
            },
            child: const Text('Update'),
          )
        ]),
      ),
    );
  }
}
