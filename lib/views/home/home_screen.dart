import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/cubits/task_cubit.dart';
import '../../logic/states/task_state.dart';
import '../../widgets/task_tile.dart';
import '../../widgets/custom_text_field.dart';
import '../../local_database/models/task_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TaskCubit, TaskState>(
        builder: (context, state) {
          if (state is TaskLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is TaskLoaded) {
            final tasks = state.tasks;
            if (tasks.isEmpty) {
              return const Center(child: Text('No tasks yet!'));
            }
            return ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return TaskTile(
                  task: task,
                  onToggle: () => context.read<TaskCubit>().toggleTaskCompletion(task),
                  onDelete: () => context.read<TaskCubit>().deleteTask(task),
                  onEdit: () => _showTaskDialog(context, task: task),
                );
              },
            );
          } else if (state is TaskError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('Initial State'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTaskDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showTaskDialog(BuildContext context, {TaskModel? task}) {
    final titleController = TextEditingController(text: task?.title ?? '');
    final descController = TextEditingController(text: task?.description ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 16),
        title: Text(task == null ? 'Add Task' : 'Edit Task'),
        content: SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(
              controller: titleController,
              label: 'Title',
            ),
            CustomTextField(
              controller: descController,
              label: 'Description',
              minLines: 3,
              maxLines: 3,
            ),
          ],
        ),
      ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                if (task == null) {
                  context.read<TaskCubit>().addTask(
                    titleController.text,
                    descController.text,
                  );
                } else {
                  task.title = titleController.text;
                  task.description = descController.text;
                  context.read<TaskCubit>().updateTask(task);
                }
                Navigator.pop(context);
              }
            },
            child: Text(task == null ? 'Add' : 'Save'),
          ),
        ],
      ),
    );
  }
}
