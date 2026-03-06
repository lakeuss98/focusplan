import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../widgets/custum_bottom_nav.dart';
import '../widgets/custum_drawer.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final String title;

  const MainLayout({super.key, required this.child, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      drawer: const CustomDrawer(), // Contient le bouton Thème
      body:child,
      bottomNavigationBar: const CustomBottomNav(), // Votre navigation
    );
  }
}
