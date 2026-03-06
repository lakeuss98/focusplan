import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:focusplan/core/l10n/app_localizations.dart';
import 'package:focusplan/core/localization/local_cubit.dart';
import 'package:focusplan/core/styles/app_colors.dart';
import 'package:focusplan/core/theme/theme_cubit.dart' show ThemeCubit;
import 'package:focusplan/features/projet/data/repositories/project_repository.dart'
    show ProjectRepository;

import '../../../core/auth/logic/cubit/auth_cubit.dart';
import '../../../core/layout/main_layout.dart';

class MyHomePage extends StatelessWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    // On peut maintenant utiliser context.read sans erreur !
    return MainLayout(title: 'title', child: Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
// Utilisation des traductions
            Text(
              AppLocalizations.of(context)?.welcomeMessage ?? "Bienvenue",
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.read<ProjectRepository>().getProjects(),
              child: Text(
                AppLocalizations.of(context)?.importProject ?? "load file",
                style: TextStyle(color: AppColors.danger(context)),
              ),
            ),
            const SizedBox(height: 20),

            TextButton(onPressed: ()=> context.read<AuthCubit>().resetApp() , child: Text("reset token button",),),

          ],
        ),
      ),
    ),
    );

  }
}

