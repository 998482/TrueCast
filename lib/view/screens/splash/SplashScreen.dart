import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soundapplication/navigation/routes.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _SplashScreen();
  }
}

class _SplashScreen extends State<SplashScreen> {
@override
void initState() {
  super.initState();
  _navigate();
}

Future<void> _navigate() async {
  await Future.delayed(const Duration(seconds: 4));

  if (mounted) {
    context.go(Approutes.splash2);
  }
}

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

  
    return 
   Scaffold(
  body:
          Stack(
      children: [
        Image.asset(
          "assets/images/screen-01 1.png",
          width: width,
          height: height,
          fit: BoxFit.cover,
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsetsGeometry.all(30),
              child: Row(
                children: [
                  SizedBox(
                    width: 106.4171142578125,
                    height: 71.96553039550781,
                    child: Image.asset("assets/images/logo.png"),
                  ),
                  SizedBox(
                    width: 176.6942901611328,
                    height: 35.78618240356445,
                    child: Image.asset(
                      "assets/images/trucast-logo-white 1.png",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    )
        
    );
  }
}
