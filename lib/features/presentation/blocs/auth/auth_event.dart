import 'package:news_app/export.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class LoginSubmitted extends AuthEvent {
  final String email;
  final String password;
  LoginSubmitted({required this.email, required this.password});
  @override
  List<Object> get props => [email, password];
}

class SignupSubmitted extends AuthEvent {
  final String email;
  final String password;
  SignupSubmitted({required this.email, required this.password});
  @override
  List<Object> get props => [email, password];
}
class SignupButtonPressed extends AuthEvent {
  final String email;
  final String password;

  SignupButtonPressed({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}
class GoogleSignInRequested extends AuthEvent {}
class AuthLogoutRequested extends AuthEvent {}

