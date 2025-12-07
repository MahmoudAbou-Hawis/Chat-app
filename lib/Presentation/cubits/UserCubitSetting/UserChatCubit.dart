import 'dart:async';
import 'dart:io';
import 'package:chat/Presentation/cubits/UserCubitSetting/UserChatsCubit.dart';
import 'package:chat/data/remote%20data%20source/FirebaseFireStore.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';

part 'UserChatCubitStates.dart';

class UserChatCubit extends Cubit<UserChatCubitStates> {
  UserChatCubit() : super(UserChatCubitStatesInit());
  List<String> msgs = [];
  final UserChatsRepo chat = UserChatsRepo();
    StreamSubscription? _chatSubscription;

  Future<void> getMessages(String userId) async {
        await _chatSubscription?.cancel();

    final stream = await chat.getChatStream(userId);
    
     _chatSubscription = stream.listen((snapshot) async {
      final docs = snapshot.docs;
      List<dynamic> messages = [];
      List<(String, String)> types = [];
      List<bool> isReceived = [];

      final dir = await getTemporaryDirectory();

      final prefs = await SharedPreferences.getInstance();
      final email = prefs.getString('userEmail')!;
      final userData = await FirebaseFirestore.instance
          .collection('users')
          .where('email', isEqualTo: email.toLowerCase())
          .get();
      final currentUserId = userData.docs.first.id;

      for (final doc in docs) {
        final data = doc.data();
        messages.add(data['message']);
        isReceived.add(data['isReceived'] as bool);

        // Handle file path for type
        String filePath = '';
        if (data['type'] == 'rec' && data['isReceived'] == true) {
          final blob = data['message'] as Blob;
          final bytes = blob.bytes;
          final fileName = doc.id + '.mp3';
          final file = File(p.join(dir.path, fileName));
          await file.writeAsBytes(bytes);

          filePath = file.path;

          // Update Firestore with local path
          await FirebaseFirestore.instance
              .collection('users')
              .doc(currentUserId)
              .collection(userId)
              .doc(doc.id)
              .update({'path': file.path});
        } else {
          // for sent messages, use existing path if exists
          filePath = data['path'] ?? '';
        }

        types.add((data['type'] as String, filePath));
      }

      emit(UserLoddedMesseging(msg: messages, type: types, isReceived: isReceived));
    });
  }

  void addNewMessage(String message, String id) {
    if (message.split('/').length > 3) {
      chat.sendMessage(true, message, id);
    } else {
      chat.sendMessage(false, message, id);
    }
    msgs.add(message);
  }

  @override
  Future<void> close() {
    _chatSubscription?.cancel();
    return super.close();
  }
}
