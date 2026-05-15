import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/cubits/settings_cubit.dart';
import '../../logic/states/settings_state.dart';
import '../../core/colors/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Theme Toggle
            BlocBuilder<SettingsCubit, SettingsState>(
              builder: (context, state) {
                return SwitchListTile(
                  title: const Text('Dark Mode'),
                  value: state.themeMode == ThemeMode.dark,
                  onChanged: (value) {
                    context.read<SettingsCubit>().toggleTheme(value);
                  },
                );
              },
            ),
            const Divider(),
            
            // Font Size Dropdown
            const Text('Font Size', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            BlocBuilder<SettingsCubit, SettingsState>(
              builder: (context, state) {
                return DropdownButton<double>(
                  value: state.fontSize,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(value: 12.0, child: Text('Small')),
                    DropdownMenuItem(value: 16.0, child: Text('Medium')),
                    DropdownMenuItem(value: 20.0, child: Text('Large')),
                    DropdownMenuItem(value: 24.0, child: Text('Extra Large')),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      context.read<SettingsCubit>().setFontSize(value);
                    }
                  },
                );
              },
            ),
            const Divider(),

            // Color Palette
            const Text('Theme Color', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            SizedBox(
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: AppColors.palette.length,
                itemBuilder: (context, index) {
                  final color = AppColors.palette[index];
                  return GestureDetector(
                    onTap: () => context.read<SettingsCubit>().setPrimaryColor(color),
                    child: Container(
                      width: 50,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white,
                          width: 2,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
