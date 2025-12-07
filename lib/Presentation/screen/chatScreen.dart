import 'dart:io';
import 'package:chat/Presentation/authCubit/authCubit.dart';
import 'package:chat/Presentation/cubits/UserCubitSetting/UserChatsCubit.dart';
import 'package:chat/Presentation/widgets/audioPlayer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audio_waveforms/audio_waveforms.dart';

import 'package:chat/Presentation/cubits/UserCubitSetting/UserChatCubit.dart';
import 'package:chat/Presentation/widgets/chatMessage.dart';
import 'package:chat/Presentation/widgets/chatSendBar.dart';

class ChatScreen extends StatefulWidget {
  final String userName;
  final String lastActiveTime;
  final String imagePhotoPath;
  final String UserId;
final void Function(BuildContext) callback;
  const ChatScreen({
    super.key,
    required this.userName,
    required this.lastActiveTime,
    required this.imagePhotoPath, required this.UserId,
    required this.callback
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  late ScrollController _scrollController ;

  @override
  void initState() {
    _scrollController= ScrollController();

    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {           
    BuildContext? cubitCtx;
    return BlocProvider(
      create: (ctx) => UserChatCubit()..getMessages(widget.UserId),
      child:  Scaffold(
            body: Column(
              children: [
          
                SafeArea(
                  bottom: false,
                  child: ListTile(
                    leading: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GestureDetector(
                          onTap: () async{
                            if (Navigator.canPop(context)){ 
                              widget.callback(context);

                                 Navigator.of(context).pop(true);

                             
                             }
                          },
                          child: const Icon(Icons.arrow_back),
                        ),
                        const SizedBox(width: 14),
                    CircleAvatar(
            radius: 28,
            backgroundImage: widget.imagePhotoPath.isEmpty
          ? const AssetImage('assets/profile.png') as ImageProvider
          : widget.imagePhotoPath.startsWith('http')
              ? NetworkImage(widget.imagePhotoPath)
              : FileImage(File(widget.imagePhotoPath)),
          ),
          
                      ],
                    ),
                    title: Text(
                      widget.userName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: widget.lastActiveTime.isEmpty
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                'Active Now',
                                style: TextStyle(
                                  color: Color.fromARGB(255, 200, 189, 189),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Padding(
                                padding: const EdgeInsets.only(top: 3.0),
                                child: Container(
                                  width: 7,
                                  height: 7,
                                  decoration: const BoxDecoration(
                                    color: Color(0xff55A99D),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Text(
                            widget.lastActiveTime,
                            style: const TextStyle(
                              color: Color.fromARGB(255, 200, 189, 189),
                            ),
                          ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset('assets/audiocall.png', width: 15, height: 20),
                        const SizedBox(width: 32),
                        Image.asset('assets/videocall.png', width: 22, height: 17),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: BlocBuilder<UserChatCubit, UserChatCubitStates>(
                    builder: (ctx, state) {
                      cubitCtx = ctx;
          
                      if (state is UserLoddedMesseging) {
                        return ListView.builder(
                        controller: _scrollController,
                          padding: EdgeInsets.zero,
                          itemCount: state.msg.length,
                          itemBuilder: (ctx, idx) {
                            final message = state.msg[idx];
                            final bool isReceived = state.isReceived[idx];
                            final bool isAudioMessage = _isAudioMessage(state.type[idx].$1);
                            final path = state.type[idx].$2;
                            if(path.isEmpty)
                            {
                              
                            }
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 6,
                                horizontal: 12,
                              ),
                              child: Align(
                                alignment: isReceived == true
                                    ? Alignment.centerLeft
                                    : Alignment.centerRight,
                                child: isAudioMessage
                                    ? AudioPlayerWidget(path:path,isSent:  !isReceived)
                                    : ChatMessage(
                                        msg: message,
                                        isReceived: !isReceived,
                                      ),
                              ),
                            );
                          },
                        );
                      } else {
                        return const Center(child: CircularProgressIndicator());
                      }
                    },
                  ),
                ),
          
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 9.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ChatSendBar(
                          onSendMessageCallback: (s) {
                            cubitCtx!.read<UserChatCubit>().addNewMessage(s,widget.UserId);
                                                        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollController.jumpTo(
            _scrollController.position.maxScrollExtent,
          );
              });
                          },
                          onSendRecordCallback: (s) {
                            cubitCtx!
                                .read<UserChatCubit>()
                                .addNewMessage(s,widget.UserId);
                                WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollController.jumpTo(
            _scrollController.position.maxScrollExtent,
          );
              });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
      
      ),
    );
  }


  bool _isAudioMessage(String message) {
       return message == "rec";
  }
}
