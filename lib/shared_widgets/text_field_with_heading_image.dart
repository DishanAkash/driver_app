import 'package:flutter/material.dart';

class TextFieldWithHeadingImage extends StatelessWidget {
  final String hint;
  final String imageLoc;

  final TextEditingController controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final double? imageWidth;
  final double? imageHeight;
  final double? textFieldWidth;

  const TextFieldWithHeadingImage({
    required this.hint,
    required this.controller,
    required this.keyboardType,
    required this.validator,
    required this.imageWidth,
    required this.imageHeight,
    required this.imageLoc,
    required this.textFieldWidth,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: const EdgeInsets.only(
            left: 8,
            right: 8,
          ),
          child: SizedBox(
            height: imageHeight,
            width: imageWidth,
            child: Image(
              image: AssetImage(imageLoc),
              height: imageHeight,
              width: imageWidth,
            ),
          ),
        ),
        hintText: hint,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(0))),
      ),
      controller: controller,
      keyboardType: keyboardType,
      style: TextStyle(fontSize: 16, height: 1),
      validator: validator,

      // ),
    );
  }
}
