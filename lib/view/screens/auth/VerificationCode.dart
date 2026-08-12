import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/widgets/BackButton.dart';
import 'package:soundapplication/widgets/custom_button.dart';

class Verificationcode extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Verificationcode();
  }
}

class _Verificationcode extends State<Verificationcode> {
  final TextEditingController otp = TextEditingController();
   void Otp_login() {
    if (otp.text.length != 5) {
    print("OTP not valid");
  } else if (otp.text == "12345") {
    context.push(Approutes.createNewPass);
  } else {
    print("Incorrect OTP");
  }
  
  }
  @override
  void dispose(){
    otp.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
     final defaultPinTheme = PinTheme(
      width: 60,
      height: 60,
      textStyle: TextStyle(
        fontSize: 22,
        color: Colors.white,
      ),
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(10),
      ),
    );
     final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body:
      SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Stack(
          children: [
            SizedBox(
                width: width,
                height: height,
                child: Image.asset(
                  "assets/images/authentication_backGround.png",
                  fit: BoxFit.cover,
                ),
              ),
          Padding(padding: EdgeInsetsGeometry.all(20),
          child: Column(children: [
             SizedBox(height: 30),
                     Row(
  children: [
    CustomBackbutton(
      pressed: () {
        context.go(Approutes.forget);
      },
    ),
    Expanded(
      child: Center(
        child: Text(
          "Forgot Password",
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),
    ),
    const SizedBox(width: 48), // Back button jitni width
  ],
),
                      SizedBox(height: 40),
                      SizedBox(height: 34,
                      width:82,
                      child:Text(
                        "Verify",
                        style: TextStyle(
                          fontWeight: FontWeight(600),
                          fontSize: 28,
                          color: Color(0xFFFFFFFF)
                        ),
                      )),
                      SizedBox(height: 5,),
                      Text("Please enter the code we sent you to email",
                      style:Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFFFFFFFF)
                      )),
                      SizedBox(height: 40,),
                      Pinput(
                        length: 5,
                        controller: otp,
                        defaultPinTheme: defaultPinTheme,
                         focusedPinTheme: defaultPinTheme.copyWith(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.cyan),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          submittedPinTheme: defaultPinTheme,

                      ),
                      SizedBox(height:40,),
                      Text("Didn’t Receive the Code ?",
                      style:Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight(500),
                        color: Color(0xFFFFFFFF)
                      )),
                      SizedBox(height: 5,),
                      Text("Resend Code",
                      style:Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight(800),
                        color: Color(0xFFFFFFFF)
                      )),
                       SizedBox(height: 50,),
                        Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        
                        children: [
                       Text(
                          "1 of 2 Complete",
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                           color: Color(0xFFFFFFFF)
                          ),
                        ),
                      ]
                      ),
                      SizedBox(height: 2,),
                       ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: 1.0, // 100% complete
                                  minHeight: 5,
                                  backgroundColor: Color(0xFF21D1DC),
                                  valueColor: AlwaysStoppedAnimation(Color(0xFF21D1DC)),
                                ),
                              ),
                              
                      SizedBox(height: 60),
                      CustomButton(
                        text: "Verify",
                        pressed: () {
                          Otp_login();
                        },
                      ),

                    


          ],
          )

          )
            

          ],
        ),

      )
    );
  }
}
