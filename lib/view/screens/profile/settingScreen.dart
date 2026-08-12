import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/viewmodels/profile_viewmodel.dart';
import 'package:soundapplication/widgets/BackButton.dart';

class SettingScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _SettingScreen();
  }
}

class _SettingScreen extends State<SettingScreen> {
  bool notification = true;
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final profileView = context.read<ProfileViewmodel>();

    return Scaffold(
      body: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/authentication_backGround.png"),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: CustomBackbutton(
                    pressed: () {
                       context.pop();
                    },
                  ),
                ),

                SizedBox(width: 80),
                Text(
                  "Settings",
                  style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    fontSize: 28,
                    fontWeight: FontWeight(600),
                    color: Color(0xFF21D1DC),
                  ),
                ),

                Expanded(
                  child: Align(
                    alignment: AlignmentGeometry.topRight,

                    child: IconButton(
                      icon: Image.asset(
                        "assets/images/logo.png",
                        width: 56,
                        height: 42.24561309814453,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ),
                SizedBox(width: 5),
              ],
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsetsGeometry.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return Dialog(
                                  child: ClipRRect(
                                    borderRadius: BorderRadiusGeometry.circular(
                                      12,
                                    ),
                                    child: profileView.imagePath != null
                                        ? Image.file(
                                            File(profileView.imagePath!),
                                            fit: BoxFit.cover,
                                          )
                                        : Image.asset(
                                            "assets/images/girlprofile.png",
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                );
                              },
                            );
                          },
                          child: Container(
                            width: 67.74138641357422,
                            height: 67.74138641357422,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Color(0xFF21D1DC),
                                width: 1, // Pehle agar 3 ya 4 tha to 1 kar do
                              ),
                            ),
                            child: ClipOval(
                              child: profileView.imagePath != null
                                  ? Image.file(
                                      File(profileView.imagePath!),
                                      fit: BoxFit.cover,
                                    )
                                  : Image.asset(
                                      "assets/images/girlprofile.png",
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          "Full Name",
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight(600),
                                color: Color(0xFFFFFFFF),
                              ),
                        ),
                      ],
                    ), //
                    SizedBox(height: 40),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Custom_Container(),
                        SizedBox(height: 20),
                        Second_Box(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget Second_Box() {
    return Container(
      width: 306.069580078125,
      height: 300,
      decoration: BoxDecoration(
        color: Color(0xFF000000),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 20, horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row_Elements(
              "assets/images/SettingScreenlist.png",
              "Terms and Conditions",
              "assets/images/ArrowButton.png",
            ),
            SizedBox(height: 20),
            Row_Elements(
              "assets/images/SettingScreenUserProfile.png",
              "Delete Account",
              "assets/images/ArrowButton.png",
            ),
            SizedBox(height: 20),
            Row_Elements(
              "assets/images/SettingScreenLock.png",
              "About us",
              "assets/images/ArrowButton.png",
            ),
            SizedBox(height: 40),
            Align(
              alignment: AlignmentGeometry.center,
              child: Container(
                width: 130,
                height: 35,
                decoration: BoxDecoration(
                  color: Color(0xFF21D1DC),
                  borderRadius: BorderRadius.all(Radius.circular(50)),
                  border: BoxBorder.all(color: Color(0xFFFFFFFF)),
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      context.go(Approutes.login);
                    },
                    child: Center(
                      child: Text(
                        "Logout",
                        style: TextStyle(
                          color: Color(0xFF000000),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget Row_Elements(String image, String text, String iconImage) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {},
          child: Image.asset(
            image,
            width: 22.70270347595215,
            height: 22.70270347595215,
          ),
        ),
        SizedBox(width: 10),

        Text(
          text,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            fontSize: 16,
            fontWeight: FontWeight(400),
            color: Color(0xFFFFFFFF),
          ),
        ),
        Expanded(
          child: Align(
            alignment: AlignmentGeometry.topEnd,
            child: GestureDetector(
              onTap: () {},
              child: Image.asset(iconImage, width: 5, height: 9),
            ),
          ),
        ),
        SizedBox(width: 10),
      ],
    );
  }

  Widget Custom_Container() {
    return Container(
      width: 306,
      height: 188,
      decoration: BoxDecoration(
        color: Color(0xFF000000),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 20, horizontal: 10),
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () {},
                  child: Image.asset(
                    "assets/images/bell.png",
                    width: 16.70270347595215,
                    height: 16.70270347595215,
                  ),
                ),
                SizedBox(width: 10),

                Text(
                  "Notifications",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight(400),
                    color: Color(0xFFFFFFFF),
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 30,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Switch(
                      value: notification,
                      activeTrackColor: const Color(
                        0xFF21D1DC,
                      ), // ON track color

                      // ON thumb color
                      inactiveTrackColor:
                          Colors.grey.shade400, // OFF track color
                      inactiveThumbColor: Colors.white,

                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      padding: EdgeInsets.zero,
                      onChanged: (value) {
                        setState(() {
                          notification = value;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            Row_Elements(
              "assets/images/PrivacyPolicy.png",
              "Privacy Policy",
              "assets/images/ArrowButton.png",
            ),
            SizedBox(height: 25),

            Row_Elements(
              "assets/images/SettingScreenLock.png",
              "Privacy Policy",
              "assets/images/ArrowButton.png",
            ),
          ],
        ),
      ),
    );
  }
}
