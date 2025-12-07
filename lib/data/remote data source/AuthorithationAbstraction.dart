


import 'package:flutter/material.dart';

abstract class AuthorithationAbstraction {

    Future<bool> SignInWithEmail({required String email,required String password});
  Future<bool> SignUpWithEmail({required String firstName , required String lastName,required String email, required String password}) ;
    Future<bool> SignOut();
}