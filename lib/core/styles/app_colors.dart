import 'package:flutter/material.dart';

class AppColors {
  // Couleurs qui ne changent JAMAIS (ex: Logo, Marque)
  static const Color brandBlue = Color(0xFF2196F3);

  // Couleurs dynamiques (dépendent du thème)
  static Color surface(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? Colors
              .white // Couleur en mode clair
        : const Color(0xFF1E1E1E); // Couleur en mode sombre
  }

  static Color text(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? Colors.black87
        : Colors.white;
  }

  static Color accent(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? const Color(0xFFE3F2FD)
        : const Color(0xFF1565C0);
  }

  static Color danger(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light
        ? const Color.fromARGB(255, 219, 219, 23)
        : const Color.fromARGB(255, 192, 52, 21);
  }
}
