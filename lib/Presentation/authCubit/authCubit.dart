


import 'package:chat/data/remote%20data%20source/FireBaseAuth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part  'authState.dart';



class Authcubit extends Cubit<AuthState> {
  final FirebaseAuthService _auth = FirebaseAuthService();

  Authcubit() :  super(AuthInit()) {}
  String ? userId = null;

 signIn(String email , String password) async  {
    await _auth.SignInWithEmail(email: email, password: password);
  }

  signUp(String firstName , String lastName ,String email , String password) async  {
    await _auth.SignUpWithEmail(email: email, password: password,firstName: firstName,lastName: lastName);
  }

  signout(){
    _auth.SignOut();
  }
  userAuthState()
  {
    _auth.userState().listen((user){
      if(user == null)
      {
        userId = null;
        emit(AuthNotAuthorized());
      }
      else
      {
        userId = user.email;
        emit(AuthAuthorized(userId:  user.email?? ""));
      }
    });
  }
}