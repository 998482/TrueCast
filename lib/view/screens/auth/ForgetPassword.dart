import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/viewmodels/auth_viewmodel.dart';
import 'package:soundapplication/widgets/BackButton.dart';
import 'package:soundapplication/widgets/custom_button.dart';
import 'package:soundapplication/widgets/custom_form_field.dart';

class ForgottenPassword extends StatefulWidget {
  const ForgottenPassword({super.key});

  @override
  State<ForgottenPassword> createState() => _ForgottenPassword();
}

class _ForgottenPassword extends State<ForgottenPassword> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController email = TextEditingController();

  bool isChecked = false;
  bool obscureText = false;
 

  @override
  void dispose() {
    email.dispose();

    super.dispose();
  }

  void login(String email) async {
    if (_formKey.currentState!.validate()) {
       final authViewModel = context.read<AuthViewModel>();
     try {
   await authViewModel.forgotPassword(email);

  if (mounted) {
    context.push(Approutes.verifiation);
  }
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(e.toString())),
  );
}
    }
  }

  @override
  Widget build(BuildContext context) {
     
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body:   Stack(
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
              physics:   const NeverScrollableScrollPhysics(),
              
 
                padding: EdgeInsetsGeometry.all(20),
                scrollDirection: Axis.vertical,
                child: Column(

                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 50),
                     
                      SizedBox(
                        width: 106.4171142578125,
                        height: 71.96553039550781,
                        child: Image.asset("assets/images/logo.png"),
                      ),
                      SizedBox(height: 5),
                      SizedBox(
                        width: 176.6942901611328,
                        height:60.340911865234375,
                        child: Image.asset(
                          "assets/images/tRUCATsOLUTION LOGO.png",
                        ),
                      ),
                      SizedBox(height: 80),
                      Center(child: Column(children: [
                      Text(
                        "Forgot password",
                        style: Theme.of(context).textTheme.displayMedium
                            ?.copyWith(color: Color(0xFF21D1DC),
                            fontSize: 25,
                            fontWeight: FontWeight(700)
                            
                            ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        "Enter email address to receive verification code",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Color(0xFFFFFFFF),
                        ),
                      ),
                      Text(
                        "verification code",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Color(0xFFFFFFFF),
                        ),
                      ),
                    ]),),

                      SizedBox(height: 20),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            CustomFormField(
                              controller: email,
                              hintText: "Email",
                              prefixicon: Image.asset("assets/images/email.png", width: 20,  height: 20,),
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
                          ],
                        ),
                      ),
                      SizedBox(height: 10),

                      SizedBox(height: 30),
                      CustomButton(
                        text: "Send Code",
                        pressed: () {
                          login(email.text);
                        },
                      ),
                    ],
                  ),
            )
              ),
                Align(
                    alignment: Alignment.topLeft,
                    
                            child: Padding(
        padding: EdgeInsets.only(top: 30, left: 5),child:
                    CustomBackbutton(
                            pressed: () {
                              context.go(Approutes.login);
                            },
                          ),
                            )
                          ),
            ],
          ),
        
      
    );
  }
}
