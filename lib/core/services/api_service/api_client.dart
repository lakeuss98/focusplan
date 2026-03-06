import 'package:dio/dio.dart';
import 'package:focusplan/core/const/env.dart';
import 'package:focusplan/core/types/types_enum.dart'; // Assurez-vous que ce chemin est correct

/// Un client API centralisé, conçu pour être instancié une seule fois.
/// Il configure Dio avec les paramètres de base et expose une méthode `request`
/// pour effectuer des appels API.
class ApiClient {
  // L'instance de Dio, privée à cette classe
  late final Dio _dio;

  /// Le constructeur configure l'instance de Dio.
  /// Il ne prend aucun paramètre car il récupère tout depuis les variables d'environnement.
  ApiClient() {
    final options = BaseOptions(
      // Utilise la variable d'environnement pour l'URL de base
      baseUrl: Env.baseUrl,

      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
        // Le token est aussi récupéré depuis l'environnement
        'Authorization': 'Bearer ${Env.apiKey}',
      },
    );

    _dio = Dio(options);

    // Ajoute un intercepteur pour les logs seulement en mode debug
    if (Env.isDebug) {
      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          requestHeader: true,
        ),
      );
    }
  }

  /// Méthode principale pour effectuer toutes les requêtes réseau.
  /// [method]: La méthode HTTP (GET, POST, etc.) via l'enum HttpMethod.
  /// [path]: Le chemin de l'endpoint (ex: '/projects').
  /// [data]: Le corps de la requête pour POST, PUT, etc.
  Future<Response> request({
    required HttpMethod method,
    required String path,
    dynamic data,
    String? baseUrl,
  }) async {
    try {
      if (baseUrl != null) {
        _dio.options.baseUrl = baseUrl;
      }
      // Effectue la requête réseau avec les options)
      print("path${path} data ${data} baseurl ${baseUrl}");
      final response = await _dio.request(
        Env.baseUrl.toString() + path,
        data: data,
        // Convertit l'enum en sa représentation String (ex: HttpMethod.GET -> "GET")
        options: Options(method: method.name),
      );
      return response;
    } on DioException catch (e) {
      // Gérer et logger les erreurs réseau de manière centralisée
      print('ApiClient - Erreur Dio : ${e.message}');
      rethrow; // Relance l'erreur pour que la couche supérieure puisse la gérer
    }
  }
}
