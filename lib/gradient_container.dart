// TODO Implement this library.
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
const startAlignment=Alignment.topLeft;
const endAlignment=Alignment.bottomRight;

final randomizer = Random();

class GradientContainer extends StatefulWidget {
   
   final List<Color> colors;
  GradientContainer({super.key, required this.colors});

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  var CurrentDiceRoll = 2;
   void rollDice() {
    setState(() {
      CurrentDiceRoll = randomizer.nextInt(6)+1;
    });
   }
  @override
  Widget build(context) {
    return Container(
      decoration:  BoxDecoration(
        gradient: LinearGradient(
          colors: widget.colors,
          begin:startAlignment,
          end:endAlignment,
        ),
      ),
      child: Center(
        child:Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          
          children: [Image.asset('assets/images/dice-$CurrentDiceRoll.png',width:200),
        TextButton(onPressed: rollDice,
        style: TextButton.styleFrom(
          foregroundColor: Colors.white,
          textStyle: const TextStyle(fontSize: 28),

        ),
         child: Text('Roll Dice', style: GoogleFonts.sancreek(),))]), 
        //styledtext(name: 'hasan',)
      ),
  );
  }
}