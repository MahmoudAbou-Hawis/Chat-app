



import 'package:chat/Presentation/widgets/CatMessage.dart';
import 'package:flutter/material.dart';



class ChatMessage extends StatelessWidget {
 final String msg;
 final bool isReceived;
 const ChatMessage({super.key,required this.msg,required this.isReceived});
 
  @override
  Widget build(BuildContext context) {
     final text =  TextSpan(text: msg);
    final textPainter =  TextPainter(text:text ,textDirection: TextDirection.ltr)..layout(maxWidth: 240);
    return Stack(
      alignment: Alignment.center,
      children: [
        CustomPaint(
          painter: ChatMessagePainter(isBottomRightNotClipped: isReceived , color: isReceived ? Color(0xff55A99D) : Color(0xffC5BCBC)),
          size: Size(textPainter.width +24,textPainter.height+25),
        ),
          Container(
            child: Text(text.text! ,),
            alignment: Alignment.center,
            width: textPainter.width+24,
          ),
        
      ],
    );
  }
  
}


