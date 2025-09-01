import 'package:flutter/material.dart';

class RectangularButton extends StatelessWidget {
  final String text;
  final Size buttonSize;
  final double fontSize;
  final VoidCallback action;
  final Color backgroundColor;
  final Color foregroundColor;

  const RectangularButton({
    required this.text,
    required this.buttonSize,
    required this.fontSize,
    required this.action,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: const BorderRadius.all(
            Radius.circular(4.0),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 0.8,
              blurRadius: 10,
              offset: Offset(0, 1),
            )
          ]),
      child: TextButton(
        onPressed: action,
        child: Text(text),
        style: ButtonStyle(
            minimumSize: MaterialStateProperty.all<Size>(buttonSize),
            foregroundColor: MaterialStateProperty.all<Color>(foregroundColor),
            backgroundColor: MaterialStateProperty.all<Color>(backgroundColor),
            textStyle: MaterialStateProperty.all<TextStyle>(TextStyle(
              fontSize: fontSize,
            ))),
      ),
    );
  }
}
