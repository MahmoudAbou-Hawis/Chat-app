import 'package:chat/Presentation/authCubit/authCubit.dart';
import 'package:chat/Presentation/cubits/UserCubitSetting/UserChatsCubit.dart';
import 'package:chat/Presentation/screen/chatScreen.dart';
import 'package:chat/Presentation/widgets/addStory.dart';
import 'package:chat/Presentation/widgets/chatProfile.dart';
import 'package:chat/Presentation/widgets/searchWidget.dart';
import 'package:chat/Presentation/widgets/userPhoto.dart';
import 'package:chat/data/remote%20data%20source/FirebaseFireStore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chat/Presentation/widgets/signupSignin.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return MultiBlocProvider(
      providers: [
        BlocProvider<Userchatscubit>(create: (context) => Userchatscubit()..init(context.read<Authcubit>().userId)),
      ],
      child: Builder(
        builder: (context) {
          return MultiBlocListener(
            listeners: [
              BlocListener<Authcubit, AuthState>(
                listener: (context, state) {
                  if (state is AuthAuthorized) {
                    context.read<Userchatscubit>().loadChats(state.userId);
                  } else {
                    context.read<Userchatscubit>().ForceUserToSignIn();
                  }
                },
              )
            ],
            child: SafeArea(
              top: true,
              bottom: false,
              child:
                  BlocBuilder<Userchatscubit, UserChatsStates>(builder: (ctx, state) {
                if (state is UserNotAuth) {
                  return Center(
                    child: ElevatedButton(
                      onPressed: () {
                        showAuthBottomSheet(context);
                      },
                      child: const Text("Sign In / Sign Up"),
                    ),
                  );
                } else if (state is UserChatsLoadded) {
                  return Column(
                    children: [
                      Row(
                        children: [
                          const SizedBox(width: 23),
                          const Text(
                            "Chat",
                            style: TextStyle(
                                fontSize: 27, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 19),
                      CustomSearchBar(
                        onTextUpdate: (text) async{
                          
                             final msg = UserChatsRepo();
                             final data =  await msg.getUsersWhichNameIsEqualTo(text);
                             if(text.isEmpty) data.clear();
                            return data.map((toElement){
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal:  16.0),
                                  child: ChatProfile(hasStatus: false,  
                                  imageLink: toElement.imagePath,       
                                   name: toElement.firstName + " " + toElement.lastName, unreadCount: 0, date: '', lastMessage: '', isStatusWatched: true,
                                    ChatCallback: () async {
                                      final result = await Navigator.push(
                                      context,
                                      CupertinoPageRoute(
                                        builder: (context) => ChatScreen(
                                          callback: (c) {
                                          },
                                          UserId: toElement.id,
                                          userName: toElement.firstName + " " + toElement.lastName ,
                                          lastActiveTime: '',
                                          imagePhotoPath: toElement.imagePath,
                                        ),
                                      ),
                                       );
                                       if(result == true )
                                       {
                                            context.read<Userchatscubit>().loadChats(
      context.read<Authcubit>().userId ?? '');
                                       }        
                            
                                    }  , PhotoCallback: (){}),
                                );
                            }).toList();
                        },
                          onSearchTap: (String text) async{
                              final msg = UserChatsRepo();
                             final data =  await msg.getUsersWhichNameIsEqualTo(text);
                                                      if(text.isEmpty) data.clear();
          
                            return data.map((toElement){
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal:  16.0),
                                  child: ChatProfile(hasStatus: false,  
                                  imageLink: toElement.imagePath,       
                                   name: toElement.firstName + " " + toElement.lastName, unreadCount: 0, date: '', lastMessage: '', isStatusWatched: true, ChatCallback: (){
                                       Navigator.push(
                                      context,
                                      CupertinoPageRoute(
                                        
                                        builder: (context) => ChatScreen(
                                          callback: (c) => {},
                                          UserId: toElement.id,
                                          userName: toElement.firstName + " " + toElement.lastName ,
                                          lastActiveTime: '',
                                          imagePhotoPath: toElement.imagePath,
                                        ),
                                      ),
                                    );                            
                                    }  , PhotoCallback: (){}),
                                );
                            }).toList();
                          }, 
                          onElementClick: (s, t) {}),
                      const SizedBox(height: 29),
                      Padding(
                        padding: const EdgeInsets.only(left: 18, right: 14),
                        child: SizedBox(
                          height: 58,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: 1,
                            itemBuilder: (cnt, idx) {
                              if (idx == 0) {
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 4.0),
                                  child: AddStory(callback: () {}),
                                );
                              } else {
                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 4.0),
                                  child: UserPhoto(
                                    PhotoCallback: () {},
                                    isStatusWatched: false,
                                    hasStatus: true,
                                    imageLink: '',
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                        child: ListView.builder(
                          itemCount: state.chats.length,
                          itemBuilder: (cnt, idx) {
                            return Padding(
                              padding: const EdgeInsets.only(
                                  left: 18, right: 14, bottom: 12),
                              child: ChatProfile(
                                hasStatus: false,
                                imageLink: state.chats[idx].image,
                                name: state.chats[idx].name,
                                unreadCount: 0,
                                date: '',
                                lastMessage: state.chats[idx].lastMsg ,
                                isStatusWatched: idx % 2 == 1,
                                ChatCallback: () async {
                               final result = await   Navigator.push(
                                    context,
                                    CupertinoPageRoute(
                                      builder: (context) => ChatScreen(
                                        callback: (x) {
                                        },
                                        UserId: state.chats[idx].userId,
                                        userName: state.chats[idx].name,
                                        lastActiveTime: '',
                                        imagePhotoPath: state.chats[idx].image,
                                      ),
                                    ),
                                  );
                                  if(result == true)
                                  {
                                        context.read<Userchatscubit>().loadChats(
      context.read<Authcubit>().userId ?? '');
                                  }
                                },
                                PhotoCallback: () {},
                              ),
                            );
                          },
                        ),
                      )
                    ],
                  );
                } else {
                  return const Center(child: CircularProgressIndicator(),);
                }
              }),
            ),
          );
        }
      ),
    );
  }


}
