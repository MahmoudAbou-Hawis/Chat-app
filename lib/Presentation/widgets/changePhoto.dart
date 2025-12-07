

import 'dart:io';

import 'package:chat/data/remote%20data%20source/FirebaseFireStore.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ChangePhoto extends StatefulWidget {
  XFile ? profilePhoto;
  final void Function(XFile ?file) onImageChage;
  ChangePhoto({super.key,required this.profilePhoto, required this.onImageChage});
  @override
  State<StatefulWidget> createState() => _changePhoto();

}

class _changePhoto extends State<ChangePhoto>
{
    bool onHover = false;

 @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.all(Radius.circular(100)),
      onTapDown: (details) {
        setState(() {
          onHover = true;
        });
      },
      onLongPress: () async{
        ImagePicker picker = ImagePicker();
       widget.profilePhoto = await picker.pickImage(source: ImageSource.gallery) ?? widget.profilePhoto ;
       widget.onImageChage(widget.profilePhoto);
        String fileName = 'images/${DateTime.now().millisecondsSinceEpoch}.png';
  String? url = await UserChatsRepo().uploadFile(File(widget.profilePhoto?.path ?? ''), fileName);
  print(url);
        setState(() {
          onHover = false;
        });
      },
      onTapUp: (details) {
        setState(() {
          onHover = false;
        });
      },
      child: Stack(
        children: [ SizedBox(
          width: 130,
          height:130,
          child: CircleAvatar(
             backgroundImage: widget.profilePhoto == null
      ? const AssetImage('assets/profile.png')
      : FileImage(File(widget.profilePhoto!.path)) 
          ),
        ),
        Container(
          width: 130,
          height: 130,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(100)),
            color: Colors.transparent,
           boxShadow: [onHover ?BoxShadow(color: const Color.fromARGB(255, 133, 128, 128).withAlpha(110)) : BoxShadow(color: Colors.transparent)]
          ),
          child: onHover ? Center(child: Icon(Icons.edit)): SizedBox()
        )
        ]
      ),
    );
  }
  
}