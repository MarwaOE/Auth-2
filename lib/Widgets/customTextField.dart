import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class customField extends StatelessWidget {
  TextEditingController controller;
  IconData icon;
  String txt;

   customField({required this.controller , required this.icon , required this.txt});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        prefixIcon: Icon(icon),
        label: Text(txt),
      ),
    );
  }
}


