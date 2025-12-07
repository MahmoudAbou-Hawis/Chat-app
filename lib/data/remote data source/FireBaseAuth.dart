import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_ui_auth/firebase_ui_auth.dart' as ui_auth;
import 'package:chat/firebase_options.dart';
import 'package:chat/data/remote data source/AuthorithationAbstraction.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FirebaseAuthService implements AuthorithationAbstraction {
  final fb_auth.FirebaseAuth _auth = fb_auth.FirebaseAuth.instance;


  @override
  Future<bool> SignInWithEmail({required String email, required String password}) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
              final prefs = await SharedPreferences.getInstance();

       await prefs.setString('userEmail', email);
      return true;
    } catch (e) {
      print('SignIn Error: $e');
      return false;
    }
  }

  @override
  Future<bool> SignUpWithEmail({required String firstName , required String lastName,required String email, required String password}) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      await FirebaseFirestore.instance.collection('users').add({
        "email" : email,
        "firstName" : firstName
        ,"lastName" : lastName,
        "imageLink" : '',
        "Chats" : []
       });
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('userEmail', email);
      return true;
    } catch (e) {
      print('SignUp Error: $e');
      return false;
    }
  }

  @override
  Future<bool> SignOut() async {
    try {
      await _auth.signOut();
      return true;
    } catch (e) {
      print('SignOut Error: $e');
      return false;
    }
  }

  Stream<fb_auth.User?> userState() {
    return _auth.authStateChanges();
  }
}
