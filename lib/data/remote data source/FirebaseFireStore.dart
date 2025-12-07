import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_storage/firebase_storage.dart';


class UserModel {
final  String firstName;
final  String lastName;
final String imagePath;
final  String id;
  UserModel( {required this.imagePath,required this.firstName,required this.lastName,required this.id});
}

class Chat {
  final String name;
  final String lastMsg;
  final String image;
  final String userId;
  Chat({required this.name, required this.lastMsg , required this.userId,required this.image});
}
class UserChatsRepo {

Future<String?> uploadFile(File file, String pathInStorage) async {
  try {
    final storageRef = FirebaseStorage.instance.ref().child(pathInStorage);
    final uploadTask = storageRef.putFile(file);

    final snapshot = await uploadTask;
    final downloadUrl = await snapshot.ref.getDownloadURL();
    return downloadUrl; // you can store this URL in Firestore
  } catch (e) {
    print('Upload error: $e');
    return null;
  }
}
Future<List<Chat>> getAllChats(String email) async {
  final dataUsers = await FirebaseFirestore.instance
      .collection('users')
      .where('email', isEqualTo: email.toLowerCase())
      .get();

  List<dynamic> chat = dataUsers.docs.first.data()['Chats'];
  List<String> chatToString = chat.map((e) => e.toString()).toList();

  List<Future<Chat>> futures = chatToString.map((action) async {
    final chatData = await FirebaseFirestore.instance.collection('users').doc(action).get();
    final userMap = chatData.data();
    final name = '${userMap?['firstName']} ${userMap?['lastName']}';
    final imageLink = userMap?['imageLink'];
    final userId = action;

    final chatInfoQuery = FirebaseFirestore.instance
        .collection('users')
        .doc(dataUsers.docs.first.id)
        .collection(userId)
        .orderBy('createdAt', descending: true)
        .limit(1);

    final chatInfoSnapshot = await chatInfoQuery.get();
    String lastMessage = '';
    if (chatInfoSnapshot.docs.isNotEmpty) {
      final lastChat = chatInfoSnapshot.docs.first;
      lastMessage = lastChat.data()['message'];
    }

    return Chat(name: name, lastMsg: lastMessage, userId: userId,image: imageLink);
  }).toList();

  return await Future.wait(futures);
}



 Future<List<UserModel>> getUsersWhichNameIsEqualTo(String name) async
  {
    final lName = name.split(' '); 
   final result = await FirebaseFirestore.instance
    .collection('users').get();
    
    List<UserModel> results = [];

    result.docs.forEach(
      (action){
        if((action.data()['firstName'] as String).contains(name.split(' ').first)
         || (action.data()['lastName'] as String).contains(name.split(' ').first)
        )
      results.add(UserModel(firstName: action.data()['firstName'], lastName: action.data()['lastName'], id:action.id, imagePath: action.data()['imageLink']));
    });
return results;

  }

  Future sendMessage(bool type, String message, String userId, {String voicePath = ''}) async {
  final prefs = await SharedPreferences.getInstance();
  String email = prefs.getString('userEmail')!.toLowerCase();

  final data = await FirebaseFirestore.instance
      .collection('users')
      .where('email', isEqualTo: email)
      .get();

  String id = data.docs.first.id;
  final now = FieldValue.serverTimestamp();

  await FirebaseFirestore.instance.collection('users').doc(id).update({
    'Chats': FieldValue.arrayUnion([userId]),
  });

  await FirebaseFirestore.instance.collection('users').doc(userId).update({
    'Chats': FieldValue.arrayUnion([id]),
  });

  await FirebaseFirestore.instance
      .collection('users')
      .doc(userId)
      .collection(id)
      .add({
    'message': type ? Blob(File(message).readAsBytesSync()) : message,
    'type': type ? 'rec' : 'text',
    'isReceived': true,
    'createdAt': now,
  });

  // Add message to sender
  await FirebaseFirestore.instance
      .collection('users')
      .doc(id)
      .collection(userId)
      .add({
    'message': type ? Blob(File(message).readAsBytesSync()) : message,
    'type': type ? 'rec' : 'text',
    'isReceived': false,
    'createdAt': now,
    'path': message,
  });
}



Future<Stream<QuerySnapshot<Map<String, dynamic>>> >getChatStream(String userId) async {
     final prefs = await SharedPreferences.getInstance();

    String  email=  prefs.getString('userEmail')!; 

    final data =   await FirebaseFirestore.instance.collection('users').where('email',isEqualTo: email.toLowerCase()).get();
  String id = data.docs.first.id;
  return FirebaseFirestore.instance
      .collection('users')
      .doc(id)
      .collection(userId)
       .orderBy('createdAt', descending: false)
      .snapshots();
}


}
