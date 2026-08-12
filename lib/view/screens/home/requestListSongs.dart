import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:soundapplication/model/channels.dart';
import 'package:soundapplication/model/requestChannelName.dart';
import 'package:soundapplication/viewmodels/profile_viewmodel.dart';
import 'package:soundapplication/widgets/BackButton.dart';

class Requestlistsongs extends StatefulWidget {
  final Channels channels;
  final String text;
  Requestlistsongs({required this.channels, required this.text});
  @override
  State<StatefulWidget> createState() {
    return _Requestlistsongs();
  }
}

class _Requestlistsongs extends State<Requestlistsongs> {
  List<Requestchannelname> songs = [];

  @override
  void initState() {
    super.initState();

    songs.add(Requestchannelname(channel: widget.channels, text: widget.text));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final profileView = context.read<ProfileViewmodel>();
    List<Requestchannelname> songs = [
      Requestchannelname(channel: widget.channels, text: "Kesariya"),
      Requestchannelname(channel: widget.channels, text: "Apna Bana Le"),
      Requestchannelname(channel: widget.channels, text: "Heeriye"),
      Requestchannelname(channel: widget.channels, text: "Tum Hi Ho"),
      Requestchannelname(channel: widget.channels, text: "Raataan Lambiyan"),
      Requestchannelname(channel: widget.channels, text: "Shayad"),
      Requestchannelname(channel: widget.channels, text: "Khairiyat"),
      Requestchannelname(channel: widget.channels, text: "Bekhayali"),
      Requestchannelname(channel: widget.channels, text: "Dil Diyan Gallan"),
      Requestchannelname(channel: widget.channels, text: "Kaise Hua"),
      Requestchannelname(channel: widget.channels, text: "Channa Mereya"),
      Requestchannelname(channel: widget.channels, text: "Hawayein"),
      Requestchannelname(channel: widget.channels, text: "Galliyan"),
      Requestchannelname(channel: widget.channels, text: "Muskurane"),
      Requestchannelname(channel: widget.channels, text: "Samjhawan"),
      Requestchannelname(channel: widget.channels, text: "Ilahi"),
      Requestchannelname(channel: widget.channels, text: "Soch Na Sake"),
      Requestchannelname(channel: widget.channels, text: "O Maahi"),
      Requestchannelname(channel: widget.channels, text: "Tera Hone Laga Hoon"),
      Requestchannelname(channel: widget.channels, text: "Pehla Nasha"),
      Requestchannelname(channel: widget.channels, text: "Kal Ho Naa Ho"),
      Requestchannelname(channel: widget.channels, text: "Jeene Laga Hoon"),
      Requestchannelname(
        channel: widget.channels,
        text: "Main Rang Sharbaton Ka",
      ),
      Requestchannelname(channel: widget.channels, text: "Agar Tum Saath Ho"),
      Requestchannelname(channel: widget.channels, text: "Zaalima"),
      Requestchannelname(channel: widget.channels, text: "Sun Saathiya"),
      Requestchannelname(
        channel: widget.channels,
        text: "Phir Aur Kya Chahiye",
      ),
      Requestchannelname(
        channel: widget.channels,
        text: "Tujh Mein Rab Dikhta Hai",
      ),
      Requestchannelname(channel: widget.channels, text: "Ae Dil Hai Mushkil"),
      Requestchannelname(channel: widget.channels, text: "Tum Se Hi"),
    ];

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
                    SizedBox(width: 5,),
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
                /*  SizedBox(width: 10,),
                  Text(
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
            
           
            Expanded(child: 
            SingleChildScrollView(
              scrollDirection: Axis.vertical,
           
              
              child:Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20,),
            Container(
              width: 321,
              height: 45,
              decoration: BoxDecoration(
                color: Color(0xFF21D1DC),
                borderRadius: BorderRadius.horizontal(right: Radius.circular(10),),
              ),
              child: Text(
                "Requested songs List ",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 23,
                  fontWeight: FontWeight(600),
                  color: Color(0xFF000000),
                ),
              ),
            ),

            SizedBox(height: 20),
          ListView.builder(
                itemCount: songs.length,
               
                
                  shrinkWrap: true,
                 physics: const NeverScrollableScrollPhysics(),
                
                padding: EdgeInsets.all(20),
               itemBuilder: (context, index) {
                return Column(
                  children: [
                    Container(
                      height: 30,
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(3),
                            child: Image.asset(
                              songs[index].channel.imageUrl,
                              width: 56,
                              height: 33,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 17),
                          Expanded(
                            child: Text(
                              songs[index].text,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF8A9A9D),
                              ),
                            ),
                          ),
                          Image.asset(
                            "assets/images/requestListScreen Song.png",
                            width: 38,
                            height:38
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              },
              ),
              ])
              )
              )
          ],
        ),
      ),
    );
  }
}
