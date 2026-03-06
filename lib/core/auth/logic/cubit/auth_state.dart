
part of 'auth_cubit.dart';

@freezed
abstract class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.firstTime() = _FirstTime; // Afficher WelcomeView
  const factory AuthState.unauthenticated() = _Unauthenticated; // Afficher Login
  const factory AuthState.authenticated() = _Authenticated; // Afficher HomePage
}
