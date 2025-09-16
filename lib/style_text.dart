import 'package:flutter/material.dart';

class styledtext extends StatelessWidget {
      final String name;

  const styledtext({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      name,
      style: TextStyle(
        color: Colors.white,
        fontSize: 28,
        
      ),
  );
  }
}