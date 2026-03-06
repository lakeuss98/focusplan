// lib/features/project/data/repositories/project_repository.dart

// Bientôt, vous importerez vos entités de domaine ici
// import 'package:focusplan/features/project/domain/entities/project_entity.dart';

import 'package:focusplan/features/projet/data/data_provider/project_local_provider.dart';

import '../data_provider/project_api_provider.dart';

class ProjectRepository {
  // Le Repository dépend du Provider pour obtenir les données réseau.
  final ProjectApiProvider _apiProvider = ProjectApiProvider();

  // Dans le futur, vous pourriez aussi avoir un data_provider de base de données locale :
  final LocalStorageProvider _localProvider = LocalStorageProvider();

  /// Récupère la liste des projets pour la couche de présentation.
  ///
  /// C'est ici que vous mettriez la logique de cache.
  Future<List<dynamic>> getProjects() async {
    try {
      // Pour l'instant, on va simplement chercher les données sur le réseau.
      print("Repository: Récupération des projets depuis l'API...");
      late List<dynamic> localProjectsData;
      final projectsData = await _apiProvider.fetchProjects();
      // localProjectsData = await _localProvider.fetchProjects();
      print(" project data take $projectsData");

      // Plus tard, vous transformerez les données brutes en entités de domaine.
      // Exemple : return projectsData.map((model) => model.toEntity()).toList();
      return projectsData;
    } catch (e) {
      // Si l'API échoue, on pourrait essayer de charger depuis le cache.
      // print("Repository: Échec de l'appel API. Tentative de chargement depuis le cache...");
      // localProjectsData;

      // Pour l'instant, on relance juste l'erreur.
      print('Erreur dans ProjectRepository (getProjects): $e');
      rethrow;
    }
  }

  /// Demande la création d'un nouveau projet.
  Future<void> addNewProject({
    required Map<String, dynamic> projectData,
  }) async {
    try {
      await _apiProvider.createProject(projectData);
      // Après la création, on pourrait vouloir invalider le cache.
    } catch (e) {
      print('Erreur dans ProjectRepository (addNewProject): $e');
      rethrow;
    }
  }
}