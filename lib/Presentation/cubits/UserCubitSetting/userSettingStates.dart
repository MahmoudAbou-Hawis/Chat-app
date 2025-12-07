

part of 'userSettingCubit.dart';

sealed class UserSettingStates {}


class UserSettingInitial extends UserSettingStates {}

class LoadingUserSetting extends UserSettingStates {}

class LoadingUserSettingSuccess extends UserSettingStates {
 final String name;
  LoadingUserSettingSuccess({required this.name});
}

class LoadingUserSettingFailed extends UserSettingStates {}

class SaveTheUserSettingSucess extends UserSettingStates {}

class SaveTheUserSettingFailed extends UserSettingStates {}



class SaveTheUserSettingInProcess extends UserSettingStates {}


class InvalidUserSettingInput extends UserSettingStates {
  final String errorMsg;
  InvalidUserSettingInput({required this.errorMsg});
}

class UserSettingstatesError extends UserSettingStates {
  final String exceptionMsg;
  UserSettingstatesError({required this.exceptionMsg});
}