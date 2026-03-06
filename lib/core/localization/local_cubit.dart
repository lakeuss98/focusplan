import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';



class LocaleCubit extends Cubit<Locale> {
  LocaleCubit() : super(const Locale('fr')); // Langue par défaut : Français

  void changeLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await  prefs.setString('local', languageCode);
    emit(Locale(languageCode));
  }
}
