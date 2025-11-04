import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Custombutton extends StatelessWidget {
  final String btntext;
  final Color bgColor;
  final VoidCallback? callback;

  Custombutton({required this.btntext, this.bgColor = Colors.black87, this.callback});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        callback!();
      },
      child: Text(btntext),
      style: ElevatedButton.styleFrom(backgroundColor: Colors.cyanAccent),
    );
  }
}
