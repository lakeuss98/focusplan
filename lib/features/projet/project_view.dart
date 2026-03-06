import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/layout/main_layout.dart';
import 'logic/bloc/project_cubit.dart';

class ProjectListPage extends StatelessWidget {
  const ProjectListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: "Mes Projets",
      child: BlocBuilder<ProjectCubit, ProjectState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: Text("Démarrage...")),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (msg) => Center(child: Text("Erreur: $msg")),
            success: (projects) => ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: projects.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final project = projects[index];
                return ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.work_outline)),
                  title: Text('project', style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: const Text("Cliquez pour voir les détails"),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // Navigation vers le layout secondaire (Details)

                  },
                );
              },
            ), reset: () {return Text('data'); },
          );
        },
      ),
    );
  }
}
