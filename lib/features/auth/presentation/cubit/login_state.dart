part of 'login_cubit.dart';


@freezed
abstract class LoginState with _$LoginState {
  const factory LoginState({
    @Default('') String email,
    @Default('') String password,
    @Default(false) bool isSubmitting,
    @Default(false) bool emailIsReady,
    @Default(false) bool passwordIsReady,

    String? errorMessage,
    @Default(false) bool isSuccess,
  }) = _LoginState;
}