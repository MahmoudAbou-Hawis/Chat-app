



import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

part 'UserEmailStates.dart';

class UserEmailCubit extends Cubit<UserEmailStates>
{
  UserEmailCubit() : super(InitLoadingEmail());
  
  String email = 'mahmoud@gmail.com';

  getUserEmail() async
  {
    emit(LoadingEmail());
    emit(LoadingEmailSuccess(email: email));
  }
}