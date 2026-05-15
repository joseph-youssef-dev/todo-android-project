import 'package:hive/hive.dart';
import '../models/task_model.dart';

class HiveBoxes {
  static const String taskBoxName = 'tasks_box';
  static const String settingsBoxName = 'settings_box';

  static Box<TaskModel> getTasks() => Hive.box<TaskModel>(taskBoxName);
  static Box getSettings() => Hive.box(settingsBoxName);
}
