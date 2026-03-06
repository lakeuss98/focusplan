import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_cubit.freezed.dart';
part 'auth_state.dart';


class AuthCubit extends Cubit<AuthState> {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  AuthCubit() : super(const AuthState.initial());

  // --- LOGIQUE DE VÉRIFICATION AU DÉMARRAGE ---
  Future<void> checkStatus() async {
    // On attend un tout petit peu pour éviter un flash visuel trop rapide
    await Future.delayed(const Duration(milliseconds: 500));

    // 1. Vérifier si l'onboarding est terminé
    final isFirstTime = await _storage.read(key: 'is_first_time');
    if (isFirstTime == null) {
      emit(const AuthState.firstTime());
      return;
    }

    // 2. Vérifier si un token de connexion existe
    final token = await _storage.read(key: 'auth_token');
    if (token != null) {
      emit(const AuthState.authenticated());
    } else {
      emit(const AuthState.unauthenticated());
    }
  }

  void completeOnboarding() async {
    await _storage.write(key: 'is_first_time', value: 'false');
    emit(const AuthState.unauthenticated());
  }

  void loginSuccess({String  token=''}) async{
    print("loggin sucess");
    //await Future.delayed(const Duration(milliseconds: 10));

    await _storage.write(key: 'auth_token',value: token);
    print("now pushed authenticated page");
    emit(AuthState.authenticated());

  }
  
  void resetApp()async{
    await _storage.deleteAll();
    emit( AuthState.firstTime() );
  }
  // Appelé quand on clique sur "Déconnexion" dans HomePage
  Future<void> logout() async {
    // On supprime uniquement le token, on garde 'is_first_time'
    // pour ne pas réafficher le Welcome au prochain coup
    await _storage.delete(key: 'auth_token');
    emit(const AuthState.unauthenticated());
  }

}

