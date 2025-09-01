import 'package:flutter/material.dart';

class LabelWithHeadingSubHeading extends StatelessWidget {
  final String subHeading;
  final String heading;

  const LabelWithHeadingSubHeading(
      {required this.heading, required this.subHeading});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: TextStyle(fontSize: 25, color: Colors.black),
        ),
        SizedBox(
          height: 10,
        ),
        Text(
          subHeading,
          style: TextStyle(fontSize: 14, color: Colors.black),
        ),
      ],
    );
  }
}
