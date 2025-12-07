

part of 'UserChatCubit.dart';


sealed class UserChatCubitStates{}

class UserChatCubitStatesInit extends UserChatCubitStates {}

class UserLoadingMessage extends UserChatCubitStates{}

class UserLoddedMesseging extends UserChatCubitStates{
final  List<dynamic> msg;
final List<(String,String)> type;
final List<bool> isReceived;
  UserLoddedMesseging({required this.msg,required this.type, required this.isReceived });
}