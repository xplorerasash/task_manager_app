import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/task_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/task_card.dart';
import 'task_edit_screen.dart';

class TaskListScreen extends StatefulWidget {
  static const routeName = '/tasks';
  const TaskListScreen({super.key});
  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}
class _TaskListScreenState extends State<TaskListScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final prov = Provider.of<TaskProvider>(context, listen: false);
    prov.loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<TaskProvider>(context);
    return Scaffold(
      body: prov.loading ? const Center(child: CircularProgressIndicator()) :
      RefreshIndicator(
        onRefresh: () => prov.loadTasks(),
        child: prov.tasks.isEmpty ? const Center(child: Text('No tasks')) :
        ListView.builder(
          itemCount: prov.tasks.length,
          itemBuilder: (ctx, i) {
            final t = prov.tasks[i];
            return TaskCard(
              task: t,
              onEdit: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TaskEditScreen(task: t))),
              onDelete: () async {
                final res = await prov.deleteTask(t.id!);
                if (res['status'] != 'success') {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'] ?? 'Delete failed')));
                }
              },
              onStatusChange: (status) async {
                final res = await prov.changeStatus(t.id!, status);
                if (res['status'] != 'success') {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'] ?? 'Status update failed')));
                }
              },
            );
          },
        ),
      ),
    );
  }
}
