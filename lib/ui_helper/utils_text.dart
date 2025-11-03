import 'package:flutter/material.dart';

TextStyle h1_text({

  FontWeight font_weight = FontWeight.normal,
  Color text_color = Colors.black,
  double font_size = 16.0

}){

  return TextStyle(

    color: text_color,
    fontWeight: font_weight,
    fontSize: font_size,


  );
}