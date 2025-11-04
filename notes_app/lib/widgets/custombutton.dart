import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String btnText;

  final Color btnColor;

  final VoidCallback? callback;

  CustomButton({required this.btnText , this.btnColor = Colors.black87 , this.callback});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        callback!();
        print("clicked..........");
      },
      style: ElevatedButton.styleFrom(backgroundColor: btnColor),
      child: Text(btnText),
    );
  }
}
