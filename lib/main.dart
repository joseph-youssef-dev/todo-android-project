import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'local_database/models/task_model.dart';
import 'local_database/hive_boxes/boxes.dart';
import 'logic/cubits/task_cubit.dart';
import 'logic/cubits/settings_cubit.dart';
import 'logic/states/settings_state.dart';
import 'views/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register TaskModel Adapter
  Hive.registerAdapter(TaskModelAdapter());

  // Open Boxes
  await Hive.openBox<TaskModel>(HiveBoxes.taskBoxName);
  await Hive.openBox(HiveBoxes.settingsBoxName);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => TaskCubit()..loadTasks()),
        BlocProvider(create: (context) => SettingsCubit()),
      ],
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          return MaterialApp(
            title: 'Flutter Todo',
            debugShowCheckedModeBanner: false,
            themeMode: state.themeMode,
            theme: ThemeData(
              primaryColor: state.primaryColor,
              colorScheme: ColorScheme.fromSeed(
                seedColor: state.primaryColor,
                primary: state.primaryColor,
              ),
              useMaterial3: true,
              textTheme: TextTheme(
                bodyLarge: TextStyle(fontSize: state.fontSize),
                bodyMedium: TextStyle(fontSize: state.fontSize),
              ),
              appBarTheme: AppBarTheme(
                backgroundColor: state.primaryColor,
                foregroundColor: Colors.white,
              ),
              floatingActionButtonTheme: FloatingActionButtonThemeData(
                backgroundColor: state.primaryColor,
                foregroundColor: Colors.white,
              ),
            ),
            darkTheme: ThemeData.dark().copyWith(
              primaryColor: state.primaryColor,
              colorScheme: ColorScheme.fromSeed(
                seedColor: state.primaryColor,
                primary: state.primaryColor,
                brightness: Brightness.dark,
              ),
              textTheme: TextTheme(
                bodyLarge: TextStyle(fontSize: state.fontSize),
                bodyMedium: TextStyle(fontSize: state.fontSize),
              ),
            ),
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
