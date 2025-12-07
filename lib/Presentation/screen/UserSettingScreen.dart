import 'dart:io';

import 'package:chat/Presentation/authCubit/authCubit.dart';
import 'package:chat/Presentation/cubits/UserCubitSetting/UserEmailCubit.dart';
import 'package:chat/Presentation/cubits/UserCubitSetting/UserPhotoCubit.dart';
import 'package:chat/Presentation/cubits/UserCubitSetting/userSettingCubit.dart';
import 'package:chat/Presentation/widgets/ProfileItem.dart';
import 'package:chat/Presentation/widgets/changePhoto.dart';
import 'package:chat/Presentation/widgets/nameView.dart';
import 'package:chat/Presentation/widgets/signupSignin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class UserSettingScreen extends StatelessWidget {
  const UserSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
      return MultiBlocProvider(
        providers: [
            BlocProvider<UserSettingCubit>(create: (context) => UserSettingCubit()..getUserSetting()),
            BlocProvider<UserPhotoCubit>(create: (context) => UserPhotoCubit()..getProfilePhoto(),),
            BlocProvider<UserEmailCubit>(create: (context) => UserEmailCubit()..getUserEmail(),)
        ],
        child: BlocBuilder<Authcubit,AuthState>(builder: (context,state){
          if(state is AuthAuthorized ){
          return  Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(width: double.infinity,height: 80,),
                BlocBuilder<UserPhotoCubit,UserPhotoSettingStates>(builder: (context, state) {
                    if(state is LoadingProfilePhoto)
                    {
                      return ChangePhoto(profilePhoto: null, onImageChage: (c){});
                    }
                    else if(state is LoadingProfilePhotoSuccess)
                    {
                    if(File(state.path).existsSync()) {
                      return ChangePhoto(profilePhoto: XFile(state.path), onImageChage: context.read<UserPhotoCubit>().setUserPhoto);
                    } else 
                    {
                      return ChangePhoto(profilePhoto: null, onImageChage: context.read<UserPhotoCubit>().setUserPhoto);
                    }
                    }
                    else
                    {
                      return SizedBox();
                    }
                },)
                ,
                const SizedBox(height: 90,),
                BlocBuilder<UserSettingCubit,UserSettingStates>(
                  builder: (ctx,state){
                  if(state is LoadingUserSettingSuccess)
                  {
                    return ProfileItem(headTitle: "Name", seconTitle: ctx.watch<UserSettingCubit>().name,
                     icon: Icons.person, callback: (_){
                      showBottomSheet(context: context, builder: (context){
                        final userSetting = ctx.read<UserSettingCubit>();
                          return NameView(callback: (ctx,name) {
                            userSetting.setUserSettingName(name: name);
                          }, nonUpdatedName: state.name);
                      }
                      );
                    }, edit: true); 
                  }
                  else
                  {
                    return SizedBox();
                  }
                }),
               const  SizedBox(height: 20,),
                BlocBuilder<UserEmailCubit,UserEmailStates>(builder: (context,state){
                  if(state is LoadingEmail)
                  {
                    return  ProfileItem(callback: (ctx){},icon: Icons.email,edit: false,headTitle: "E-Mail",seconTitle: '',);
                  }
                  else if(state is LoadingEmailSuccess)
                  {
                    return ProfileItem(callback: (ctx){},icon: Icons.email,edit: false,headTitle: "E-Mail",seconTitle: state.email,);
                  }
                  else
                  {
                    return ProfileItem(callback: (ctx){},icon: Icons.email,edit: false,headTitle: "E-Mail",seconTitle: '',);
                  }
                }),

                Expanded(
                  child: GestureDetector(
                    onTap: (){
                      context.read<Authcubit>().signout();
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                      Icon(Icons.exit_to_app),
                      Text(" Sign Out")
                      ]
                    ),
                  ),
                )
              ],
            
            );
          }
          else
          {
          return    SafeArea(
              top: true,
              bottom: false,
              child:  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        showAuthBottomSheet(context);
                      },
                      child: const Text("Sign In / Sign Up"),
                    ),
                  ));
          }

        })  
        );  }
}