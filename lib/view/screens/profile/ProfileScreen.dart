

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:soundapplication/model/profileModel.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/viewmodels/profile_viewmodel.dart';
import 'package:soundapplication/widgets/BackButton.dart';
import 'package:soundapplication/widgets/custom_button.dart';
import 'package:soundapplication/widgets/custom_form_field.dart';

class ProfileScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _ProfileScreen();
  }
}

class _ProfileScreen extends State<ProfileScreen> {
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController address = TextEditingController();
  final key = GlobalKey<FormState>();
  final bool obscureText = false;

  bool obscurePasswordText = false;
  Future<void> saveProfile(
    String email,
    String address,
    String username,
    String mobileno,
  ) async {
    if (key.currentState!.validate()) {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final user = ProfileModel(username, email, address, mobileno, uid);

      final vm = context.read<ProfileViewmodel>();
      final output = await vm.addProfile(user);
      if (!mounted) return;
      if (output == "Profile Saved") {
        context.go(Approutes.favouritechannels);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(vm.error ?? " Profile Not Saved")),
        );
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/authentication_backGround.png"),
            fit: BoxFit.cover,
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 40),
            Row(
              children: [
                CustomBackbutton(
                  pressed: () {
                    context.go(Approutes.favouritechannels);
                  },
                ),

                Expanded(
                  child: Center(
                    child: Text(
                      "Edit Profile",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF21D1DC),
                      ),
                    ),
                  ),
                ),

                IconButton(
                  onPressed: () {
                       context.push(Approutes.settingScreen);
                  },
                  icon: Image.asset(
                    "assets/images/settings.png",
                    width: 22,
                    height: 22,
                  ),
                ),
              ],
            ),

            SizedBox(width: 40),
            Expanded(child: 
            SingleChildScrollView(
              scrollDirection: Axis.vertical,
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                GestureDetector(
                onTap: () async {
                  await context.read<ProfileViewmodel>().getProfileImage();
                },
                child: Consumer<ProfileViewmodel>(
                  builder: (context, vm, child) {
                    return Container(
                      width: 86,
                      height: 86,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF21D1DC),
                         width: 2.0,
                        ),
                      ),
                      child: ClipOval(
                        child: vm.profileImage != null
                            ? Image.file(
                                vm.profileImage!,
                                fit: BoxFit.cover,
                              )
                            : ClipRRect(
                              borderRadius: BorderRadiusGeometry.circular(30),

                              child: Image.asset(
                                "assets/images/girlprofile.png",
                                width:8,
                                height: 85,
                                fit: BoxFit.cover,
                              ),
                      ),
                    )
                    );
                  },
                ),
              ),
                  SizedBox(width: 10),
                  Text(
                    "Change Profile Picture",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 15,
                      fontWeight: FontWeight(500),
                    ),
                  ),

                  Form(
                    key: key,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Full Name",
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                fontSize: 15,
                                fontWeight: FontWeight(500),
                                color: Color(0xFF21D1DC),
                              ),
                        ),
                        SizedBox(height: 10),
                        CustomFormField(
                          controller: name,
                          hintText: "Enter your Full Name",
                          prefixicon: Image.asset(
                            "assets/images/person.png",
                            width: 17,
                            height: 17,
                          ),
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
                        Text(
                          "Phone",
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                fontSize: 15,
                                fontWeight: FontWeight(500),
                                color: Color(0xFF21D1DC),
                              ),
                        ),
                        SizedBox(height: 10),
                        CustomFormField(
                          controller: phone,
                          hintText: "Enter your Phone Number",
                          prefixicon: Image.asset(
                            "assets/images/mobile_icon.png",
                            width: 17,
                            height: 17,
                          ),
                          color: Color(0xFF000000),
                          obscuretext: obscureText,

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your phone number";
                            }

                            if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
                              return "Enter a valid 10-digit phone number";
                            }

                            return null;
                          },
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Email ID",
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                fontSize: 15,
                                fontWeight: FontWeight(500),
                                color: Color(0xFF21D1DC),
                              ),
                        ),
                        SizedBox(height: 10),

                        CustomFormField(
                          controller: email,
                          hintText: "Enter your Email Id",
                          prefixicon: Image.asset(
                            "assets/images/email.png",
                            width: 20,
                            height: 20,
                          ),
                          color: Color(0xFF000000),
                          obscuretext: obscureText,

                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter your email";
                            }

                            if (!RegExp(
                              r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                            ).hasMatch(value)) {
                              return "Please enter a valid email";
                            }

                            return null;
                          },
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Address",
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                fontSize: 15,
                                fontWeight: FontWeight(500),
                                color: Color(0xFF21D1DC),
                              ),
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: address,
                          obscureText: obscureText,
                          maxLines: 2,
                          style: TextStyle(color: Color(0xFFFFFFFF)),

                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Please enter your address";
                            }

                            if (value.trim().length < 10) {
                              return "Address should be at least 10 characters";
                            }

                            return null;
                          },

                          decoration: InputDecoration(
                            hintText: "Your Address",

                            hintStyle: const TextStyle(
                              color: Color(0xFFFFFFFF),
                            ),
                            prefixIcon: Padding(
                              padding: EdgeInsets.fromLTRB(8, 14, 0,40),
                              child: Image.asset(
                                "assets/images/adress_icon.png",
                                width: 12.256333351135254,
                                height: 22.835609436035156,
                                fit: BoxFit.contain,
                              ),
                            ),

                            filled: true,

                            fillColor: Color(0xFF000000),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(
                                color: Color(0xFFDBE7E8),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(
                                color: Color(0xFFDBE7E8),
                              ),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(
                                color: Color(0xFFDBE7E8),
                              ),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(
                                color: Color(0xFFDBE7E8),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30),
                  CustomButton(
                    text: "Save Changes",
                    pressed: () {
                      saveProfile(
                        email.text,
                        address.text,
                        name.text,
                        phone.text,
                      );
                    },
                  ),
                ],
              ),
            ),
            )
          ],
        ),
      ),
    );
  }
}
