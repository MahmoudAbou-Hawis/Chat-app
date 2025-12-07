


import 'package:chat/Presentation/screen/UserSettingScreen.dart';
import 'package:chat/Presentation/screen/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class LayoutScreen extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _LayoutScreen();
}


class _LayoutScreen extends State<LayoutScreen>
{
  int index = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, 
     body:  Column(key: Key("coloumn"),
          children: [
        Expanded(
      child: index == 1 
          ?  HomeScreen() 
          : index == 0 ? UserSettingScreen() : SizedBox(),
    ),
          Container(
            height: 1,
            color: Color(0xffC5BCBC),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width -40,
                  height: 60,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                     _buildIconButton(
                  key: Key("person"),
                  imagePath: 'assets/person.png',
                  index: 0,
                ),
                _buildIconButton(
                  key: Key("person2"),
                  imagePath: 'assets/persons.png',
                  index: 1,
                ),
                _buildIconButton(
                  key: Key("camera"),
                  imagePath: 'assets/camera.png',
                  index: 2,
                ),
                _buildIconButton(
                  key: Key("Setting"),
                  imagePath: 'assets/setting.png',
                  index: 3,
                ),
                    ],
                  ),
                ),
              ],
            ),
          )
          ]

        )
      
    );
  }

 Widget _buildIconButton({required Key key, required String imagePath, required int index}) {
  return InkWell(
    
       highlightColor: Colors.transparent, 
   splashColor: Colors.transparent,
    key: key,
    
    onTap: () {
      if(index != this.index)
      {
        setState(() { this.index = index;});
      }
    } ,
    child: Container(
      decoration: BoxDecoration(border: BorderDirectional(bottom: BorderSide(width: 5,color: (this.index == index) ? Color(0xff007665) : Colors.transparent))),
      height: 40,
      width: 77,
      child: Center(
        child: SizedBox(
               width: 20,
          height: 20,
          child: Image.asset(
            fit: BoxFit.contain,
            imagePath,
            color: (this.index == index) ? Color(0xff007665) : Color(0xffC5BCBC),
               
          ),
        ),
      ),
    ),
  ); 
}
}
