import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:soundapplication/model/channels.dart';
import 'package:soundapplication/model/requestChannelName.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/viewmodels/profile_viewmodel.dart';
import 'package:soundapplication/widgets/BackButton.dart';
import 'package:soundapplication/widgets/custom_button.dart';
import 'package:soundapplication/widgets/custom_form_field.dart';

class Requestscreen extends StatefulWidget {
  final Channels channels;
  Requestscreen({required this.channels});
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _Requestscreen();
  }
}

class _Requestscreen extends State<Requestscreen> {
  TextEditingController songName = TextEditingController();
  TextEditingController email = TextEditingController();
  final _songs = GlobalKey<FormState>();
  bool obscureText = false;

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
        child:  Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
               SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                    SizedBox(height: 5),
                 /* GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Dialog(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: profileView.imagePath == null
                                  ? Image.asset(
                                      "assets/images/girlprofile.png",
                                      fit: BoxFit.cover,
                                    )
                                  : Image.file(
                                      File(profileView.imagePath!),
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          );
                        },
                      );
                    },
                    child: Container(
                      width: 28,
                      height: 28.394594192504883,
                      decoration: BoxDecoration(),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: profileView.imagePath != null
                            ? Image.file(File(profileView.imagePath!))
                            : Image.asset("assets/images/girlprofile.png"),
                      ),
                    ),
                  ),*/
                  Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: CustomBackbutton(
                    pressed: () {
                       context.pop();
                    },
                  ),
                ),
                     SizedBox(width: 10,),

                 /* Text(
                    "Name",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight(600),
                      color: Color(0xFFFFFFFF),
                    ),
                  ),*/
                  Expanded(
                    child: Align(
                      alignment: AlignmentGeometry.topRight,

                      child: IconButton(
                        icon: Image.asset(
                          "assets/images/logo.png",
                          width: 66,
                          height: 49.24561309814453,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ),
                    SizedBox(width: 5,)
                ],
              ),
              SizedBox(height: 15),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
              

                  padding: EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Text(
                        "Request song",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 28,
                          fontWeight: FontWeight(700),
                          color: Color(0xFF21D1DC),
                        ),
                      ),
                      SizedBox(height: 25),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          ClipRRect(
                           borderRadius: BorderRadiusGeometry.circular(12),
                            child:
                          Image.asset(
                            widget.channels.imageUrl,
                            width: 340.4068298339844,
                            height: 295.0476837158203,
                            fit: BoxFit.cover,
                          ),
                          )
                        ],
                      ),
                      SizedBox(height: 30),
                      Form(
                        key: _songs,
                        child: Column(
                          children: [
                            CustomFormField(
                              controller: songName,
                              hintText: "Enter the Song Name",
                              

                              color: Color(0xFF000000),
                              obscuretext: obscureText,

                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Enter a valid Song name";
                                }

                                if (value.length<3) {
                                  return "Song name doesnot exist";
                                }

                                return null;
                              },
                            ),
                            SizedBox(height: 20),
                            CustomFormField(
                              controller: email,
                              hintText: "Email",
                              color: Color(0xFF000000),

                              obscuretext: obscureText,

                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter your email";
                                }

                                if (!RegExp(
                                  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                                ).hasMatch(value.trim()) || value.length<10) {
                                  return "Please enter a valid email or mobile no";
                                }

                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30,),
                      CustomButton(text: "Submit", pressed: (){
                                if (_songs.currentState!.validate()) {
                                context.push(
                                  Approutes.requestListScreen,
                                  extra: Requestchannelname(
                                    channel: widget.channels,
                                    text: songName.text.trim(),
                                  ),
                                );
                              }
                                })
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      
    );
  }
}
