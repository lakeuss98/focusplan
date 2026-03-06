import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:focusplan/core/styles/app_colors.dart';
import 'package:focusplan/core/styles/app_theme.dart';
import '../cubit/login_cubit.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!), backgroundColor: Colors.red),
          );
        }
      },
        builder: (context, state) {
        return  Scaffold(
          appBar: AppBar(
            title: const Text("Connexion"),
            //automaticallyImplyLeading: true,
            centerTitle: true,
            // leading: IconButton(onPressed: ()=> Navigator.pop(context) , icon: Icon(Icons.arrow_back_ios,), ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(onChanged: context.read<LoginCubit>().onEmailChanged, keyboardType: TextInputType.emailAddress, decoration: InputDecoration(
                  labelText: "Email",
                  hintText: "exemple@gmail.com",
                  // errorText: state.email.isNotEmpty && !state.isEmailValid ? "Email invalide" : null,
                ),
                ),
                TextField(onChanged: context.read<LoginCubit>().onPasswordChanged, obscureText: true),
                const SizedBox(height: 20),
                ElevatedButton(

                  style: ElevatedButton.styleFrom(
                    // On utilise la couleur du thème si prêt, sinon gris
                    foregroundColor: (state.emailIsReady && state.passwordIsReady) ? Colors.white :Theme.of(context).primaryColor ,
                    backgroundColor: (state.emailIsReady && state.passwordIsReady) ? Theme.of(context).primaryColor : Colors.grey,
                    disabledBackgroundColor: Colors.grey.shade300,
                  ),
                  onPressed: (state.emailIsReady && state.passwordIsReady && !state.isSubmitting)
                      ? () => context.read<LoginCubit>().login()
                      : null,                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 6,
                    children: [
                      Text("Se connecter",),
                      Visibility(child: CircularProgressIndicator(),visible:state.isSubmitting ,),
                    ],
                  ),
                ),

              ],
            ),
          ),
        );
        },
    );

}
}
