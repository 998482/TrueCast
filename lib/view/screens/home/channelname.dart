import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:soundapplication/model/channels.dart';
import 'package:soundapplication/model/requestChannelName.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/viewmodels/profile_viewmodel.dart';
import 'package:soundapplication/widgets/BackButton.dart';

class Channelname extends StatefulWidget {
  final Channels channels;
  Channelname({required this.channels});

  @override
  State<StatefulWidget> createState() {
    return _Channelname();
  }
}

class _Channelname extends State<Channelname> {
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 35),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: 5),
                Align(
                  alignment: AlignmentGeometry.topLeft,
                  child: CustomBackbutton(
                    pressed: () {
                      context.pop();
                    },
                  ),
                ),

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
                SizedBox(width: 10),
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
                        "assets/images/apple play-01 1.png",
                        width: 36,
                        height: 36,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Expanded(
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.all(20),
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    Text(
                      widget.channels.channelName,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight(700),
                        color: Color(0xFF21D1DC),
                      ),
                    ),
                    SizedBox(height: 30),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(12),

                          child: Image.asset(
                            widget.channels.imageUrl,
                            width: 300,
                            height: 300,
                            fit: BoxFit.cover,
                          ),
                        ),

                        Image.asset(
                          "assets/images/playbutton.png",
                          width: 28,
                          height: 29,
                        ),
                      ],
                    ),
                    SizedBox(height: 40),
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(
                        horizontal: 40,
                        vertical: 10,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            "assets/images/songPlayicon.png",
                            width: 45,
                            height: 45,
                          ),

                          Image.asset(
                            "assets/images/songpalyicon2.png",
                            width: 45,
                            height: 45,
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomSongButton(() {
                          context.push(
                            Approutes.requesSong,
                            extra: widget.channels,
                          );
                        }, "Request Song"),
                        CustomSongButton(() {
                          context.push(
                            Approutes.requestListScreen,
                            extra: Requestchannelname(
                              channel: widget.channels,
                              text: widget.channels.title,
                            ),
                          );
                        }, "My song List"),
                      ],
                    ),
                    SizedBox(height: 35),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: Image.asset(
                            "assets/images/Youtube.png",
                            width: 61.85774230957031,
                            height: 63.26359939575195,
                          ),
                        ),

                        IconButton(
                          onPressed: () {},
                          icon: Image.asset(
                            "assets/images/Instagram.png",
                            width: 61.85774230957031,
                            height: 63.26359939575195,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Image.asset(
                            "assets/images/facebook.png",
                            width: 61.85774230957031,
                            height: 63.26359939575195,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Image.asset(
                            "assets/images/snapshot.png",
                            width: 61.85774230957031,
                            height: 63.26359939575195,
                          ),
                        ),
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

  Widget CustomSongButton(VoidCallback pressed, String text) {
    return Container(
      width: 129,
      height: 33,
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
            pressed();
          },
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: Color(0xFF000000),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
