import 'package:flutter/material.dart';

Color selectColor(String? colorString) {
  switch (colorString?.toLowerCase()) {
    case 'red':
      return Colors.red;
    case 'blue':
      return Colors.blue;
    case 'yellow':
      return Colors.yellow;
    case 'green':
      return Colors.green;
    default:
      return Colors.black;
  }
}
