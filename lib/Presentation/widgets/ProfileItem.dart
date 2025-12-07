


import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class ProfileItem extends StatelessWidget {
  final String headTitle;
  final String seconTitle;
  final IconData icon;
  final void Function(BuildContext) callback;
  final bool edit;
  const ProfileItem({super.key, required this.headTitle, required this.seconTitle, required this.icon, required this.callback, required this.edit});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => callback(context),
        splashColor: !edit  ? Colors.transparent : Colors.grey,
  highlightColor:  !edit ? Colors.transparent : Colors.grey,
  hoverColor: !edit ? Colors.transparent : Colors.grey, 
  focusColor: !edit ? Colors.transparent : Colors.grey,
      
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22),
        child: Row(
          children: [
            Icon(icon),
            SizedBox(width: 19,),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(headTitle,style: TextStyle(
                        fontSize: 18,
                        color: Color(0xffC5BCBC),
                      ),),
                    ],
                  ),
                  Row(
                    children: [
                      Text(seconTitle,
                      style: TextStyle(
                        fontSize: 15
                      ),)
                    ],
                  )
                ],
              ),
            ),
            if(edit)
            Icon(Icons.edit,color: Color(0xff007665),)
          ],
        ),
      ),
    );
  }

  
}