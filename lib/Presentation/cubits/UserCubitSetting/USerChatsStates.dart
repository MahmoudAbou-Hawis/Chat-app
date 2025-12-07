
part of 'UserChatsCubit.dart';

sealed class UserChatsStates {}

class UserChatInit extends UserChatsStates {}

class UserNotAuth extends UserChatsStates {}

class UserChatLoading extends UserChatsStates {}

class UserChatsLoadded extends UserChatsStates {
  List<Chat> chats;
  UserChatsLoadded({required this.chats});
}

