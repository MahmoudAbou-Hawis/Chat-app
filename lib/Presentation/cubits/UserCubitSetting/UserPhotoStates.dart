
part of 'UserPhotoCubit.dart';

sealed class UserPhotoSettingStates  {}

class InitLoadingPhoto extends UserPhotoSettingStates {}

class LoadingProfilePhoto extends UserPhotoSettingStates {}

class LoadingProfilePhotoSuccess extends UserPhotoSettingStates {
  final String path;

  LoadingProfilePhotoSuccess({required this.path});
}
class LoadingProfilePhotoFailed extends UserPhotoSettingStates {}