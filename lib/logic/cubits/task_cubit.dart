import 'package:flutter_bloc/flutter_bloc.dart';
import '../../local_database/hive_boxes/boxes.dart';
import '../../local_database/models/task_model.dart';
import '../states/task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());

  void loadTasks() {
    emit(TaskLoading());
    try {
      final box = HiveBoxes.getTasks();
      final tasks = box.values.toList();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  Future<void> addTask(String title, String description) async {
    final box = HiveBoxes.getTasks();
    final task = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
    );
    await box.add(task);
    loadTasks();
  }

  Future<void> updateTask(TaskModel task) async {
    await task.save();
    loadTasks();
  }

  Future<void> deleteTask(TaskModel task) async {
    await task.delete();
    loadTasks();
  }

  Future<void> toggleTaskCompletion(TaskModel task) async {
    task.isCompleted = !task.isCompleted;
    await task.save();
    loadTasks();
  }
}
