import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/widgets/BackButton.dart';
import 'package:soundapplication/widgets/customPassword.dart';
import 'package:soundapplication/widgets/custom_button.dart';
import 'package:soundapplication/widgets/custom_form_field.dart';

class Createnewpassword extends StatefulWidget {
  const Createnewpassword({super.key});

  @override
  State<Createnewpassword> createState() => _Createnewpassword();
}

class _Createnewpassword extends State<Createnewpassword> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController newpassword = TextEditingController();
  final TextEditingController reenter = TextEditingController();

  bool isChecked = false;
  bool obscureText = false;

  @override
  void dispose() {
    newpassword.dispose();
    reenter.dispose();

    super.dispose();
  }

  Future<void> login() async {
    if (_formKey.currentState!.validate() && newpassword.text == reenter.text) {
      print("Password Changed Successful");
      showresetDialog(context);
      await Future.delayed(const Duration(seconds: 2));
      // Dialog close
      if (mounted) {
        Navigator.of(context).pop();
      }

      if (mounted) {
        context.go(Approutes.login);
      }
    }
  }

  void showresetDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: Container(
            height: 338,
            width: 240,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Color(0xFFFFFFFF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 120.3810043334961,
                  height: 121.03881072998047,
                  child: Image.asset("assets/images/createPasswordPopUP.png"),
                ),
                SizedBox(height: 2),
                Text(
                  "Congratulations !",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 19,
                    fontWeight: FontWeight(700),
                    color: Color(0xFF000000),
                  ),
                ),

                Text(
                  "Password Reset successful ",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight(400),
                    color: Color(0xFF000000),
                  ),
                ),
                Text(
                  "You’ll be redirected to the",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight(400),
                    color: Color(0xFF000000),
                  ),
                ),
                Text(
                  "login screen now",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight(400),
                    color: Color(0xFF000000),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body:SingleChildScrollView(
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

              Padding(
                padding: EdgeInsetsGeometry.all(20),
                child:  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 30),


                            Row(
                                children: [
                                  CustomBackbutton(
                                    pressed: () {
                                      context.go(Approutes.verifiation);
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
                      Text(
                        "Create New Password",
                        style: Theme.of(context).textTheme.displaySmall
                            ?.copyWith(color: Color(0xFFFFFFFF),
                            fontSize: 28,
                            fontWeight: FontWeight(600)),
                      ),
                      SizedBox(height: 50),

                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                           CustomPasswordField(
                              controller: newpassword,
                              hintText: "Enter new Password ",
                              prefixicon: Image.asset(
                                "assets/images/lock.png",
                                width: 17,
                                height: 17,
                              ),
                              color: Color(0xFF000000),
                              obscuretext: obscureText,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscureText = !obscureText;
                                  });
                                },
                                icon: Image.asset(
                                  obscureText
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
                              controller: reenter,
                              hintText: "Re-Enter new Password",
                              prefixicon: Image.asset(
                                "assets/images/lock.png",
                                width: 17,
                                height: 17,
                              ),
                              color: Color(0xFF000000),
                              obscuretext: obscureText,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    obscureText = !obscureText;
                                  });
                                },
                                icon: Image.asset(
                                  obscureText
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
                                } else if (reenter.text != newpassword.text) {
                                  return "Password do not match";
                                } else {
                                  return null;
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 50),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,

                        children: [
                          Text(
                            "2of2 Complete",
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: Color(0xFF21D1DC)),
                          ),
                        ],
                      ),
                      SizedBox(height: 2),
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
                        text: "Update",
                        pressed: () {
                          login();
                        },
                      ),
                    ],
                  ),
                
              ),
            ],
          ),
        ),
      
    );
  }
}
