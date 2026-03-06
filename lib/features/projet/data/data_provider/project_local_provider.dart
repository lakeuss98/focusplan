import 'package:focusplan/core/services/local_storage_service/local_storage_service.dart';
import 'package:focusplan/core/types/types_enum.dart';
import 'package:focusplan/features/projet/data/model/project.dart';

class LocalStorageProvider {
  // Instance de votre client API. Dans une app complète, vous l'injecteriez avec GetIt.
  // final LoacalStorageService _loacalStorageService = LoacalStorageService();

  LoacalStorageService _loacalStorageService = LoacalStorageService();

  /// Récupère la liste de tous les projets depuis l'API.
  Future<List<dynamic>> fetchProjects() async {
    try {
      final response = await _loacalStorageService.request<Project>(
        method: LocalMethod.GET,
        fromJson: Project.fromJson,
      );

      // Pour l'instant, on retourne la liste brute.
      // Plus tard, on la transformera en une liste de `ProjectModel`.
      // Exemple : return (response.data as List).map((json) => ProjectModel.fromJson(json)).toList();
      return response as List<dynamic>;
    } catch (e) {
      // Si une erreur survient dans ApiClient, elle est relancée et capturée ici.
      // On peut la logger ou la transformer en une exception plus spécifique.
      print('Erreur dans ProjectApiProvider (fetchProjects): $e');
      rethrow; // Relance l'erreur pour que le Repository puisse la gérer.
    }
  }

  /// Envoie un nouveau projet à l'API.
  ///
  /// Le paramètre `projectData` serait un `Map<String, dynamic>` généré depuis un `ProjectModel`.
  Future<void> createProject(dynamic projectData, String key) async {
    try {
      final response = await _loacalStorageService.request<Project>(
        method: LocalMethod.CREATE,
        value: projectData,
        fromJson: Project.fromJson,
      );
      return response;
    } catch (e) {
      print('Erreur dans ProjectApiProvider (createProject): $e');
      rethrow;
    }
  }

  // Vous ajouteriez ici d'autres méthodes : updateProject, deleteProject, etc.
}
