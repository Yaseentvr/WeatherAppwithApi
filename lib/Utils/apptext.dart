import 'package:flutter/material.dart';

class Apptext extends StatelessWidget {
 final String? data;
 final double? fontSize;
 final FontWeight? weight;
 final Color? color;
  const Apptext({super.key, this.data, this.fontSize, this.weight, this.color});

  @override
  Widget build(BuildContext context) {
    return Text(
      overflow: TextOverflow.ellipsis,
      data ?? '',style: TextStyle(
      fontSize: fontSize,
      fontWeight: weight,
      color: color,
    ),);
  }
}