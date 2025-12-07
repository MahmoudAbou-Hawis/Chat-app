



import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

part 'UserPhotoStates.dart';

class UserPhotoCubit extends Cubit<UserPhotoSettingStates>
{
  UserPhotoCubit() : super(InitLoadingPhoto());
  
static String image = '';

  getProfilePhoto() async
  {
    emit(LoadingProfilePhoto());

    emit(LoadingProfilePhotoSuccess(path: image));
  }

  void setUserPhoto(XFile? photoPath) {
    image = photoPath?.path ?? '';
  }
  
}