import 'package:flutter/material.dart';

class TextFieldWithUnderlineBorder extends StatelessWidget {
  final String hint;
  final TextInputType keyboardType;

  final TextEditingController controller;
  final String? Function(String?)? validator;

  const TextFieldWithUnderlineBorder(
      {required this.hint,
      required this.keyboardType,
      required this.controller,
      required this.validator});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        decoration: InputDecoration(
          hintText: hint,
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.black),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.blue),
          ),
        ),
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(fontSize: 14, height: 1),
        validator: validator);
  }
}
