


import 'package:chat/Presentation/cubits/UserCubitSetting/UserChatCubit.dart';
import 'package:chat/data/remote%20data%20source/FirebaseFireStore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


part 'USerChatsStates.dart';

class Userchatscubit extends Cubit<UserChatsStates> {
  Userchatscubit() : super(UserChatInit());
  UserChatsRepo charRepo = UserChatsRepo();
  
  ForceUserToSignIn(){
    emit(UserNotAuth());
  }

  loadChats(String UserId) async
  {
    emit(UserChatsLoadded(chats: await charRepo.getAllChats(UserId)));
  }

  init(String ? id) async{
    if(id == null)
    {
      emit(UserNotAuth());
    }
    else
        emit(UserChatsLoadded(chats:  await charRepo.getAllChats(id)));

  }
  
}