import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

part 'userSettingStates.dart';

class UserSettingCubit extends Cubit<UserSettingStates> {
  UserSettingCubit() : super(UserSettingInitial());

  String name = "Mahmoud Sofar";
    String imagePath = "/Users/user/Library/Developer/CoreSimulator/Devices/5D1F330A-F7D0-4F59-8844-C10F5D9D7779/data/Containers/Data/Application/6707EEEC-4F7A-4458-A9E1-396F2828970B/tmp/image_picker_9DCEB733-9ED9-402D-83A1-ED7BA16B75C2-2301-0000000A0D5AFE93.jpg";

  void getUserSetting()async {
    emit(LoadingUserSetting());

    emit(LoadingUserSettingSuccess(name: name));
    
  }

  /// Updates user name and emits state
  void setUserSettingName({
    required String name,
  }) {
    this.name = name;


    emit(SaveTheUserSettingInProcess());

    // Simulate save success
    emit(LoadingUserSettingSuccess(name: name));
  }

  /// Updates user photo and emits state

}
