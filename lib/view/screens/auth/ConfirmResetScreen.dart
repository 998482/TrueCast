import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/widgets/BackButton.dart';
import 'package:soundapplication/widgets/customPassword.dart';
import 'package:soundapplication/widgets/custom_button.dart';


class Confirmresetscreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _Confirmresetscreen();
  }
}

class _Confirmresetscreen extends State<Confirmresetscreen> {


  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body:SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            height: height,
            width: width,
           decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/authentication_backGround.png"),
            fit: BoxFit.cover,
          ),
        ),

        child: 
                    
                                  Padding(
                                    padding: EdgeInsetsGeometry.all(20),
                                    child:  Column(
                                    
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                                      SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                    CustomBackbutton(
                            pressed: () {
                              context.go(Approutes.resetPassword);
                            },
                          ),]),
                                                      SizedBox(
                                                        width: 106.4171142578125,
                                                        height: 71.96553039550781,
                                                        child: Image.asset("assets/images/logo.png"),
                                                      ),
                                                      SizedBox(height: 5),
                                                               SizedBox(
                        width: 176.6942901611328,
                        height: 60.340911865234375,
                        child: Image.asset(
                          "assets/images/tRUCATsOLUTION LOGO.png",
                        ),
                      ),
                                                              SizedBox(height: 40),
                                                              SizedBox(
                                                                width: 157.61898803710938,
                                                                height: 158.48028564453125,
                                                                child: Image.asset("assets/images/createPasswordPopUP.png"),                    
                                                                  ),
                                                                  SizedBox(height: 10),
                                                              Text(
                                                                "Password reset",
                                                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                                                  fontSize: 25,
                                                                  color: Color(0xFF21D1DC),
                                                                  fontWeight: FontWeight(700),
                                                                ),
                                                              ),
                                                                    SizedBox(height: 10,),
                                                              Text(
                                                              "Your Password has been reset successfully",
                                                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                                fontSize: 15,
                                                                color: Color(0xFFFFFFFF),
                                                                fontWeight: FontWeight(500),
                                                              ),
                                                            ),
                                        
                                              
                                                      SizedBox(height: 60),
                                                      CustomButton(
                                                        text: "Back to Home",
                                                        pressed: () {
                                                          
                                                        },
                                                      ),
                                              ],
                                            ),
                                          ),
                                  
                    
                  ),
                ),
              
          
          );
    
  }
}
