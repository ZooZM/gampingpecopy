part of 'login_cubit.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}




class LoginLoading extends LoginState {}
class FormValidState extends LoginState {

  final bool isValid;
  FormValidState({required this.isValid});
}

class LoginSuccess extends LoginState {
  final UserLoginModel user;

    LoginSuccess({required this.user});
}

class LoginError extends LoginState {
  final String errorMessage;

    LoginError({required this.errorMessage});
}
class LoginPasswordVisibilityToggled extends LoginState {}
