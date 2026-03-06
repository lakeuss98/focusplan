// lib/features/project/data/data_providers/project_api_provider.dart

import 'package:focusplan/core/services/api_service/api_client.dart';
import 'package:focusplan/core/types/types_enum.dart'; // <-- Importez votre ApiClient
// Bientôt, vous importerez vos modèles de données ici
// import 'package:focusplan/features/project/data/models/project_model.dart';

class ProjectApiProvider {
  // Instance de votre client API. Dans une app complète, vous l'injecteriez avec GetIt.
  final ApiClient _apiClient = ApiClient();

  /// Récupère la liste de tous les projets depuis l'API.
  Future<List<dynamic>> fetchProjects() async {
    try {
      print("method ${HttpMethod.GET} ");
      final response = await _apiClient.request(
        method: HttpMethod.GET,
        path: '/projects', // Le chemin spécifique pour récupérer les projets
      );

      // Pour l'instant, on retourne la liste brute.
      // Plus tard, on la transformera en une liste de `ProjectModel`.
      // Exemple : return (response.data as List).map((json) => ProjectModel.fromJson(json)).toList();
      print("response apiclient $response");
      return response.data as List<dynamic>;
    } catch (e) {
      // Si une erreur survient dans ApiClient, elle est relancée et capturée ici.
      // On peut la logger ou la transformer en une exception plus spécifique.
      print('Erreur dans ProjectApiProvider data_provider (fetchProjects): $e');
      rethrow; // Relance l'erreur pour que le Repository puisse la gérer.
    }
  }

  /// Envoie un nouveau projet à l'API.
  ///
  /// Le paramètre `projectData` serait un `Map<String, dynamic>` généré depuis un `ProjectModel`.
  Future<void> createProject(Map<String, dynamic> projectData) async {
    try {
      await _apiClient.request(
        method: HttpMethod.POST,
        path: '/projects',
        data: projectData, // Les données du nouveau projet
      );
    } catch (e) {
      print('Erreur dans ProjectApiProvider (createProject): $e');
      rethrow;
    }
  }

  // Vous ajouteriez ici d'autres méthodes : updateProject, deleteProject, etc.
}
