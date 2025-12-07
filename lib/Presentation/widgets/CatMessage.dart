import 'package:flutter/material.dart';

class ChatMessagePainter extends CustomPainter
{
 final bool isBottomRightNotClipped;
 final Color color;
  ChatMessagePainter({required this.isBottomRightNotClipped , required this.color});
  @override
  void paint(Canvas canvas, Size size) {
   final paint = Paint();
    final rect = RRect.fromLTRBAndCorners(0, 0, size.width , size.height,topRight: Radius.circular(100),topLeft: Radius.circular(100),bottomLeft: isBottomRightNotClipped ==false ? Radius.circular(0) : Radius.circular(100),bottomRight: isBottomRightNotClipped==true ? Radius.circular(0) : Radius.circular(100));
    canvas.drawRRect(rect, paint..color = color);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}