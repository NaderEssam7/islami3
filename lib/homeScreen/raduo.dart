import 'package:flutter/material.dart';

class Raduoo extends StatelessWidget {
  const Raduoo({super.key});

  @override
  Widget build(BuildContext context) {
    return  Container(
        width: double.infinity,
        decoration: BoxDecoration(image:DecorationImage(image: AssetImage("assets/Background (3).png",
        ),
            fit: BoxFit.cover
        ),
        ),
    );
  }
}
