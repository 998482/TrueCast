import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/viewmodels/auth_viewmodel.dart';
import 'package:soundapplication/widgets/BackButton.dart';
import 'package:soundapplication/widgets/customPassword.dart';
import 'package:soundapplication/widgets/custom_button.dart';
import 'package:soundapplication/widgets/custom_form_field.dart';

class SignupScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _SignupScreen();
  }
}

class _SignupScreen extends State<SignupScreen> {
  final TextEditingController username = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  bool obscureText = false;
  bool obscurePassword = false;
  @override
void dispose() {
  username.dispose();
  email.dispose();
  password.dispose();
  confirmPassword.dispose();
  super.dispose();
}

  final _signUpFormKey = GlobalKey<FormState>();
  bool isChecked = false;
  void SignUp(String email, String password) async {
    if (_signUpFormKey.currentState!.validate()) {
      final authViewModel = context.read<AuthViewModel>();
      final output = await authViewModel.register(email, password);
      if (!mounted) return;
      if (output != null) {
        context.go(Approutes.resetPassword);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(authViewModel.error ?? "SignUp Failed")),
        );
      }
    }
  }

  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body:  Stack(
            children: [
              Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(
                            "assets/images/authentication_backGround.png",
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  
                  
              SingleChildScrollView(

                padding: EdgeInsetsGeometry.all(20),
                child: Center(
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
                        "Sign Up",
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
                        child: Column(
                          children: [
                            CustomFormField(
                              controller: username,
                              hintText: "Username",
                              prefixicon: Image.asset("assets/images/person.png", width: 17,  height: 17,),
                              color: Color(0xFF000000),
                              obscuretext: obscureText,

                              validator: (value) {
                                if (value == null) {
                                  return "Please Enter a value";
                                } else if (value.length < 3) {
                                  return "Enter a valid name";
                                } else {
                                  return null;
                                }
                              },
                            ),
                            SizedBox(height: 20),

                            CustomFormField(
                              controller: email,
                              hintText: "Email",
                              prefixicon:Image.asset("assets/images/email.png", width: 20,  height: 20,),
                              color: Color(0xFF000000),
                              obscuretext: obscureText,

                            
                             validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "Please enter your email";
                                  }

                                  if (!RegExp(
                                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                                  ).hasMatch(value.trim())) {
                                    return "Please enter a valid email";
                                  }

                                  return null;
                                }
                            ),
                            SizedBox(height: 20),

                            CustomPasswordField(
                              controller: password,
                              hintText: "Password",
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
                              hintText: "Confirm Password",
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
                                } else if (confirmPassword.text !=
                                    password.text) {
                                  return "Password doest not match";
                                } else {
                                  return null;
                                }
                              },
                            ),

                            SizedBox(height: 10),
                            Padding(
                              padding: EdgeInsetsGeometry.directional(
                                start: 10,
                              ),
                              child: Row(
                                children: [
                                  Checkbox(
                                    value: isChecked,
                                    onChanged: (value) {
                                      setState(() {
                                        isChecked = value!;
                                      });
                                    },
                                  ),
                                  SizedBox(width: 2),
                                  Text(
                                    "I Agree with",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(color: Color(0xFFFFFFFF)),
                                  ),

                                  TextButton(
                                    onPressed: () {},
                                    child: Text(
                                      "Privacy",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(color: Color(0xFF21D1DC)),
                                    ),
                                  ),

                                  Text(
                                    "and",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(color: Color(0xFFFFFFFF)),
                                  ),

                                  TextButton(
                                    onPressed: () {},
                                    child: Text(
                                      "Privacy",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(color: Color(0xFF21D1DC)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 30),
                            CustomButton(
                              text: "Sign Up",
                              pressed: () {
                                SignUp(email.text, password.text);
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
               Align(
                    alignment: Alignment.topLeft,
                    
                            child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 2,vertical: 30)
        ,child:
                    CustomBackbutton(
                            pressed: () {
                              context.go(Approutes.login);
                            },
                          ),
                            )
                          ),
            
            ]
          ),
        
      
    );
  }
}
