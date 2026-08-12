import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/viewmodels/auth_viewmodel.dart';
import 'package:soundapplication/widgets/BackButton.dart';
import 'package:soundapplication/widgets/customPassword.dart';
import 'package:soundapplication/widgets/custom_button.dart';
import 'package:soundapplication/widgets/custom_form_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreen();
}

class _LoginScreen extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  

  bool isChecked = false;
  bool obscureText = false;
  bool obscurePassword = false;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void login(String email, String password) async {
    if (_formKey.currentState!.validate()) {
       final viewModel = context.read<AuthViewModel>();
      final output = await viewModel.login(email, password);
      if (!mounted) return;
      if (output != null) {
        context.go(Approutes.favouritechannels);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(viewModel.error ?? "Login Failed")),
        );
      }
    }
  }

  @override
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

              Positioned.fill(
      child:
                  
               SingleChildScrollView(
                scrollDirection: Axis.vertical,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsetsGeometry.all(20),
                child:  Column(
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
                      SizedBox(height: 80),
                      Text(
                        "Login to your account",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Color(0xFFFFFFFF),
                        ),
                      ),
                      SizedBox(height: 20),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            CustomFormField(
                              controller: email,
                              hintText: "Email",
                              prefixicon: Image.asset("assets/images/email.png",
                              height: 17,
                              width: 18,),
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
                              prefixicon:Image.asset("assets/images/lock.png", width: 17,  height: 17,),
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
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: EdgeInsetsGeometry.directional(start: 10),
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
                              "Remember me",
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: Color(0xFFFFFFFF)),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 30),
                      CustomButton(
                        text: "Log in",
                        pressed: () {

                          login(email.text,password.text);
                        },
                      ),
                      SizedBox(height: 25),

                      TextButton(
                        onPressed: () {
                          context.push(Approutes.forget);
                        },
                        child: Text(
                          "Forgot the password?",
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: Color(0xFFFFFFFF)),
                        ),
                      ),
                      SizedBox(height: 20),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don’t have an account? ",
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(color: Color(0xFFFFFFFF)),
                              ),
                              TextButton(
                                onPressed: () {
                                  context.push(Approutes.signup);
                                },
                                child: Text(
                                  "Sign Up",
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(color: Color(0xFF21D1DC)),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                
              ),)
              /*Align(
                    alignment: Alignment.topLeft,
                    
                            child: Padding(
        padding: EdgeInsets.only(top: 30, left: 20),child:
                    CustomBackbutton(
                            pressed: () {
                              context.go(Approutes.splash2);
                            },
                          ),
                            )
                          ),*/
            ],
          ),
        
     
    );
  }
}
