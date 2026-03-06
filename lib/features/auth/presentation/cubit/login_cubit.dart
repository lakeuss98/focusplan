import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/auth/logic/cubit/auth_cubit.dart';



part 'login_state.dart';
part 'login_cubit.freezed.dart';

class LoginCubit extends Cubit<LoginState> {
  final AuthCubit _authCubit; // Pour notifier le succès global
  // final AuthRepository _repository; // Injecte ton repo ici plus tard

  LoginCubit(this._authCubit) : super(const LoginState()){_validate(); }

  // Regex simple pour valider un email
  final RegExp _emailRegExp = RegExp(
    r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
  );
  // Mise à jour des champs en temps réel
  void onEmailChanged(String value)
      {
        emit(state.copyWith(email: value, errorMessage: null));
      _validate();
      }
  void onPasswordChanged(String value) {
    emit(state.copyWith(password: value, errorMessage: null));
    _validate();
  }
  void setEmailOnReady({required bool isReady}) => emit(state.copyWith(emailIsReady: isReady));
  void setPawdOnReady({required bool isReady}) => emit(state.copyWith(passwordIsReady: isReady));

  void _validate() {
    final isEmailValid = _emailRegExp.hasMatch(state.email);
    final isPasswordValid = state.password.length >= 8;

    // isReady est vrai SEULEMENT si les deux conditions sont remplies
    emit(state.copyWith(emailIsReady: isEmailValid ,  passwordIsReady:isPasswordValid));
  }
  Future<void> login() async {
    // 1. Validation basique
    if (state.email.isEmpty || state.password.isEmpty) {
      emit(state.copyWith(errorMessage: "Tous les champs sont obligatoires"));
      return;
    }

    emit(state.copyWith(isSubmitting: true));

    try {
      // 2. Appel API (Simulé ici)
      await Future.delayed(const Duration(seconds: 2));
      String fakeToken = "jwt_token_123";

      // 3. Succès : On met à jour l'état local ET on prévient l'AuthCubit
      emit(state.copyWith(isSubmitting: false, isSuccess: true));
      print(" loggggggggg  ${state.toString()} ");
      _authCubit.loginSuccess(token: fakeToken);

    } catch (e) {
      emit(state.copyWith(isSubmitting: false, errorMessage: "Identifiants invalides"));
    }
  }

}
