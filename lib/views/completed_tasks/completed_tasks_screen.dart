import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/cubits/task_cubit.dart';
import '../../logic/states/task_state.dart';
import '../../widgets/task_tile.dart';

class CompletedTasksScreen extends StatelessWidget {
  const CompletedTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TaskCubit, TaskState>(
        builder: (context, state) {
          if (state is TaskLoaded) {
            final completedTasks = state.tasks.where((t) => t.isCompleted).toList();
            if (completedTasks.isEmpty) {
              return const Center(child: Text('No completed tasks!'));
            }
            return ListView.builder(
              itemCount: completedTasks.length,
              itemBuilder: (context, index) {
                final task = completedTasks[index];
                return TaskTile(
                  task: task,
                  onToggle: () => context.read<TaskCubit>().toggleTaskCompletion(task),
                  onDelete: () => context.read<TaskCubit>().deleteTask(task),
                  onEdit: () {}, // Edit not needed here but kept for UI consistency
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
