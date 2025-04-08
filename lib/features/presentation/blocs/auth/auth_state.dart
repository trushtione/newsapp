
import 'package:news_app/export.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthSuccess extends AuthState {}
class AuthFailure extends AuthState {
  final String error;
  AuthFailure(this.error);
  
  @override
  List<Object> get props => [error];
}
class AuthGoogleSuccess extends AuthState {
  final User user;
  AuthGoogleSuccess(this.user);
  
  @override
  List<Object> get props => [user];
}
class AuthProfileIncomplete extends AuthState {
  final User user;
  AuthProfileIncomplete(this.user);
}
class AuthLoggedOut extends AuthState {}
