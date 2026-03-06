import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:focusplan/core/types/types_enum.dart';

class LoacalStorageService {
  final FlutterSecureStorage flutterSecureStorage = const FlutterSecureStorage(
    aOptions: AndroidOptions.defaultOptions,
  );
  AndroidOptions getAndroidOptions() =>
      const AndroidOptions(encryptedSharedPreferences: true);

  LoacalStorageService() {}

  Future<dynamic> request<T>({
    String? key = "key",
    dynamic value,
    required LocalMethod method,
    required T Function(Map<String, dynamic>) fromJson,
    // required T Function()=> Map<String, dynamic> toJson,
    bool Function(T)? where,
  }) async {
    try {
      late dynamic localData;
      late dynamic localDatas;
      // late dynamic response;
      if (key == null) {
        localDatas = await flutterSecureStorage.readAll(
          aOptions: getAndroidOptions(),
        );
      } else {
        localData = await flutterSecureStorage.read(
          aOptions: getAndroidOptions(),
          key: key,
        );
      }

      switch (method) {
        case LocalMethod.GET:
          if (localData == null || localDatas == null) {
            return [];
          }
          if (localDatas == null && localData != null) {
            List<dynamic> decoded = jsonDecode(localData);
            return decoded
                .map((b) => fromJson(b as Map<String, dynamic>))
                .toList();
          } else {
            List<dynamic> decoded = jsonDecode(localDatas);
            return decoded;
            // .map((b) => fromJson(b as Map<String, dynamic>))
            // .toList();
          }

        case LocalMethod.CREATE:
          return await flutterSecureStorage.write(
            aOptions: getAndroidOptions(),
            value: value,
            key: key.toString(),
          );

        case LocalMethod.UPDATE:
          await flutterSecureStorage.delete(key: key.toString());
          final g = await flutterSecureStorage.write(
            aOptions: getAndroidOptions(),
            value: value,
            key: key.toString(),
          );
          return g;

        case LocalMethod.DELETE:
          if (key == null) {
            return await flutterSecureStorage.deleteAll(
              aOptions: getAndroidOptions(),
            );
          } else {
            return await flutterSecureStorage.delete(
              key: key,
              aOptions: getAndroidOptions(),
            );
          }

        default:
          List<dynamic> decoded = jsonDecode(localData);
          return decoded
              .map((b) => fromJson(b as Map<String, dynamic>))
              .toList();
      }
    } catch (e) {
      print("Erreur storage :$e");
      rethrow;
    }
  }
}
