


part of  'authCubit.dart';

sealed class AuthState {}


class AuthInit extends AuthState {}


class AuthNotAuthorized extends AuthState {}

class AuthAuthorized extends AuthState {
 final String userId;
  AuthAuthorized( {required this.userId});
}