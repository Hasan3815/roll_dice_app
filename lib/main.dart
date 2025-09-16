import 'package:flutter/material.dart';

import 'package:roll_dice_app/gradient_container.dart';


void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: GradientContainer(colors:[const Color.fromARGB(255, 121, 111, 146),
            Color.fromARGB(255, 187, 79, 94)]),
      ),
  ),
  );
}




 