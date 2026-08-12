import 'package:flutter/material.dart';

class CustomSplashButton extends StatelessWidget {
  final String text;

  final VoidCallback pressed;

  const CustomSplashButton({super.key, required this.text, required this.pressed});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 289,
      height: 45,
      decoration: BoxDecoration(
        color: Color(0xFFFFFFFF),
        borderRadius: BorderRadius.all(Radius.circular(50)),
        border: BoxBorder.all(
          color: Color(0xFF21D1DC),
        )

      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
             pressed();
          },
          child:  Center(
            child: Text(
             text,
              style: TextStyle(
                color: Color(0xFF000000),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
