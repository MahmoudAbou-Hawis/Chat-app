
part of 'UserEmailCubit.dart';

sealed class UserEmailStates {}

class InitLoadingEmail extends UserEmailStates {}

class LoadingEmail extends UserEmailStates {}

class LoadingEmailSuccess extends UserEmailStates {
  String email;
  LoadingEmailSuccess({required this.email});
}

class LoadingEmailFailed extends UserEmailStates {}