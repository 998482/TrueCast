import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/widgets/custom_button.dart';
import 'package:soundapplication/widgets/custom_splahButton.dart';

class SplashScreen2 extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _SplashScreen2();
  }
}

class _SplashScreen2 extends State<SplashScreen2> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    // );
    return Scaffold(
      body:  Container(
          width: width,
          height: height,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/images/splash2Screenbackg.png"),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(height: 40),
                SizedBox(
                  width: 828,
                  height: 552,
                  child: Image.asset("assets/images/girl music2 1.png"),
                ),
                Positioned(
      bottom: 220,
      left: 0,
      right: 0,
      child: CustomSplashButton(
        text: "Get Started",
        pressed: () {
          context.go(Approutes.login);
        },
      ),
                ),
                 Positioned(
      bottom: 160,
      left: 5,
      right: 0,
      child: Text("From the latest to the greatest hits, play",
      style:Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: Color(0xFFFFFFFF),
        fontSize: 15,
        fontWeight: FontWeight(400)
      ))
                ),
                Positioned(
      bottom: 140,
      left: 0,
      right: 0,
      child: Text("favorite Channels on Trucast now!",
      textAlign: TextAlign.center,
      style:Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: Color(0xFFFFFFFF),
        fontSize: 15,
        fontWeight: FontWeight(400)

      ))
                ),
                  Positioned(
      bottom: 60,
      left: 0,
      right: 0,
      child: SizedBox(
        height: 48.69064712524414,
        width: 72,
        child: Image.asset("assets/images/logo.png")
      )
      ),
                


                

              
              ],
            ),
          ),
        ),
      
    );
  }
}
