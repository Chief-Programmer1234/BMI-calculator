import 'package:bmi/constant.dart';
import 'package:flutter/material.dart';

class ButtonKey extends StatelessWidget {
  const ButtonKey({super.key, required this.onPressed, required this.text});
  final String text;
  final VoidCallback? onPressed;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        color: kbuttonColor,
        margin: const EdgeInsets.all(15.0),
        width: double.infinity,
        height: kbuttonHeight,
        child: Center(child: Text(text, style: largeButtonTextStyle)),
      ),
    );
  }
}
//   Navigator.pushNamed(context, '/result');
//            },
