
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/auth/logic/cubit/auth_cubit.dart';


class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.rocket_launch, size: 100, color: Colors.blue),
            const Text("Bienvenue sur FocusPlan", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.read<AuthCubit>().completeOnboarding(),
              child: const Text("Commencer l'aventure"),
            ),
            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}
