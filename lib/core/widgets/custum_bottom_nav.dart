import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:focusplan/features/home/view/home_page.dart';

import 'custum_nav/cubit/navigation_cubit.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> routes = ["path/1","path2"];
    // On récupère l'index actuel depuis le Cubit
   // final currentIndex = context.watch<NavigationCubit>().state;
    final currentIndex=0;
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: (index) {
        Navigator.of(context).push( MaterialPageRoute(builder: (context)=> MyHomePage(title: "title") , ) );
        //context.read<NavigationCubit>().setPage(index);
        // Ajoutez ici votre logique de navigation (ex: PageController ou GoRouter)
      },
      type: BottomNavigationBarType.fixed, // Garde les labels visibles
      selectedItemColor: Theme.of(context).primaryColor,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Accueil',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search),
          label: 'Recherche',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications),
          label: 'Alertes',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profil',
        ),
      ],
    );
  }
}
