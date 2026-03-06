import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SecondaryLayout extends StatelessWidget {
  final Widget child;
  final String title;

  const SecondaryLayout({super.key, required this.child, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: const BackButton(), // Bouton retour explicite
      ),
      body: child,
    );
  }
}
