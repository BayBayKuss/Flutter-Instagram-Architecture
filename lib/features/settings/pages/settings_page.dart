/*

  SETTINGS PAGE

  - dark mode
  - blocked users
  - account settings

 */

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instagram_clone/responsive/constrained_scaffold.dart';
import 'package:instagram_clone/themes/theme_cubit.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  // build UI
  @override
  Widget build(BuildContext context) {
    // theme cubit
    final themeCubit = context.watch<ThemeCubit>();

    // is dark mode
    bool isDarkMode = themeCubit.isDarkMode;

    return ConstrainedScaffold(
      appbar: AppBar(title: const Text("Settings")),

      body: Column(
        children: [
          // dark mode tile
          ListTile(
            title: Text("Dark mode"),
            trailing: CupertinoSwitch(
              value: isDarkMode,
              onChanged: (value) {
                themeCubit.toggleTheme();
              },
            ),
          ),
        ],
      ),
    );
  }
}
