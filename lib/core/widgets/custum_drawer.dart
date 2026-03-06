import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../theme/theme_cubit.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(child: Text("Paramètres")),
          // Switch de Thème
          BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, state) {
              return ListTile(
                leading: Icon(state.isDark ? Icons.dark_mode : Icons.light_mode),
                title: const Text("Mode Sombre"),
                trailing: Switch(
                  value: state.isDark,
                  onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
                ),
              );
            },
          ),
          // Section Traduction (Exemple)
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text("Langue"),
            onTap: () { /* Votre logique de traduction */ },
          ),
        ],
      ),
    );
  }
}
