import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/widgets/BackButton.dart';
import 'package:soundapplication/widgets/customPassword.dart';
import 'package:soundapplication/widgets/custom_button.dart';


class Resetpasword extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _Resetpasword();
  }
}

class _Resetpasword extends State<Resetpasword> {
  final TextEditingController currentPassword = TextEditingController();
  final TextEditingController newpassword = TextEditingController();
 
  final TextEditingController confirmPassword = TextEditingController();

  bool obscurePassword = false;
  final _signUpFormKey = GlobalKey<FormState>();
  bool isChecked = false;
  void PasswordReset() {
    if (_signUpFormKey.currentState!.validate()) {
      context.go(Approutes.favouritechannels);
    }
  }
  @override
void dispose() {
  currentPassword.dispose();
  newpassword.dispose();
  confirmPassword.dispose();
  super.dispose();
}

  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body:  Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  "assets/images/authentication_backGround.png",
                  fit: BoxFit.cover,
                ),
              ),
              Align( alignment: Alignment.topLeft,
              child: Padding(
                padding: EdgeInsets.only(top: 30, left: 20),
                child: CustomBackbutton(
                            pressed: () {
                              context.go(Approutes.signup);
                            },
                          ) ),

              ),
              SingleChildScrollView(
                padding: EdgeInsets.all(20),
                scrollDirection: Axis.vertical,
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                     SizedBox(height: 30),
                      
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
                      Text(
                        "Reset Password",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 25,
                          color: Color(0xFF21D1DC),
                          fontWeight: FontWeight(700),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "WELCOME! Please enter your details",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 14,
                          color: Color(0xFFFFFFFF),
                          fontWeight: FontWeight(500),
                        ),
                      ),
                      SizedBox(height: 40),
                      Form(
                        key: _signUpFormKey,
                        child: 
                        Column(

                          children: [
                           
                          

                         
                         

                            CustomPasswordField(
                              controller: currentPassword,
                              hintText: "Enter Current Password",
                              prefixicon: Image.asset("assets/images/lock.png", width: 20,  height: 20,),
                              color: Color(0xFF000000),
                              obscuretext: obscurePassword,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscurePassword = !obscurePassword;
                                  });
                                },
                                icon: Image.asset(
                                obscurePassword
                                      ? "assets/images/visibility_off_FILL0_wght300_GRAD0_opsz24 1.png"
                                      : "assets/images/visibility_off_FILL0_wght300_GRAD0_opsz24 1.png",
                                  width: 18,
                                  height: 18,
                                ),
                              ),
                              validator: (value) {
                               if (value == null || value.trim().isEmpty) {
                                return "Password is Empty";
                              } else if (value.length < 6) {
                                  return "Password to weak";
                                } else {
                                  return null;
                                }
                              },
                            ),
                            SizedBox(height: 20),
                            CustomPasswordField(
                              controller: newpassword,
                              hintText: "New Password",
                              prefixicon: Image.asset("assets/images/lock.png", width: 20,  height: 20,),
                              color: Color(0xFF000000),
                              obscuretext: obscurePassword,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscurePassword = !obscurePassword;
                                  });
                                },
                                icon: Image.asset(
                           obscurePassword
                                      ? "assets/images/visibility_off_FILL0_wght300_GRAD0_opsz24 1.png"
                                      : "assets/images/visibility_off_FILL0_wght300_GRAD0_opsz24 1.png",
                                  width: 18,
                                  height: 18,
                                ),
                              ),
                              validator: (value) {
                                if (value == null) {
                                  return "Password is Empty";
                                } else if (value.length < 6) {
                                  return "Password to weak";
                                } else {
                                  return null;
                                }
                              },
                            ),
                                
                          SizedBox(height: 20),
                            CustomPasswordField(
                              controller: confirmPassword,
                              hintText: "Confirm New Password",
                              prefixicon:Image.asset("assets/images/lock.png", width: 20,  height: 20,),
                              color: Color(0xFF000000),
                              obscuretext: obscurePassword,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscurePassword = !obscurePassword;
                                  });
                                },
                                icon: Image.asset(
                               obscurePassword
                                      ? "assets/images/visibility_off_FILL0_wght300_GRAD0_opsz24 1.png"
                                      : "assets/images/visibility_off_FILL0_wght300_GRAD0_opsz24 1.png",
                                  width: 18,
                                  height: 18,
                                ),
                              ),
                              validator: (value) {
                                if (value == null) {
                                  return "Password is Empty";
                                } else if (value.length < 6) {
                                  return "Password to weak";
                                } else if(confirmPassword.text!=newpassword.text){
                                  return "Password not match";
                                }
                                else{
                                  return null;
                                }
                              },
                            ),
                       
                           
                            SizedBox(height: 60),
                            CustomButton(
                              text: "Update Password",
                              pressed: () {
                                 PasswordReset();
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                
              ),
               Align( alignment: Alignment.topLeft,
              child: Padding(
                padding: EdgeInsets.only(top: 30, left: 20),
                child: CustomBackbutton(
                            pressed: () {
                              context.go(Approutes.signup);
                            },
                          ) ),

              ),
            ],
          ),
      
      
    );
  }
}
