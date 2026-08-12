import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:soundapplication/model/channels.dart';
import 'package:soundapplication/model/img_model.dart';
import 'package:soundapplication/model/profileModel.dart';
import 'package:soundapplication/navigation/routes.dart';
import 'package:soundapplication/viewmodels/auth_viewmodel.dart';
import 'package:soundapplication/viewmodels/profile_viewmodel.dart';
import 'package:soundapplication/widgets/searchBar.dart';

class Favouritechannels extends StatefulWidget {
  @override
  State<Favouritechannels> createState() => _Favouritechannels();
}

class _Favouritechannels extends State<Favouritechannels> {
  @override
  void initState()  {
     super.initState();
   filteredChannels = List.from(channelsList);
  }

  TextEditingController search = TextEditingController();
  List<ImgModel> Img = [
  ImgModel(img: "assets/images/topHindiChannel.png"),
ImgModel(img: "assets/images/TopBollywood.png"),
ImgModel(img: "assets/images/TrendinChannels.png"),
ImgModel(img: "assets/images/channel4.png"),
ImgModel(img: "assets/images/top50Channels.png"),
ImgModel(img: "assets/images/channel1.png"),
ImgModel(img: "assets/images/TheLineinsong.png"),
ImgModel(img: "assets/images/TeluguLoveSong.png"),
ImgModel(img: "assets/images/spidyChannel.png"),
ImgModel(img: "assets/images/SadsongChannel.png"),
ImgModel(img: "assets/images/channels3.png"),
ImgModel(img: "assets/images/OOpsChannels.png"),
ImgModel(img: "assets/images/NewRelease.png"),
ImgModel(img: "assets/images/LatestsongsBollywood.png"),
ImgModel(img: "assets/images/kissanradio.png"),
ImgModel(img: "assets/images/classicChannel.png"),


  ];
  List<Channels> filteredChannels = [];

List<Channels> channelsList = [
  Channels("HeadPhoneBoy", "HeadPhone", "assets/images/headPhoneBoy.png"),

  Channels("Top Hindi Hits", "Best Hindi Songs", "assets/images/topHindiChannel.png"),
  Channels("Top Bollywood", "Latest Bollywood Hits", "assets/images/TopBollywood.png"),
  Channels("Trending Music", "Trending Songs 2026", "assets/images/TrendinChannels.png"),

  Channels("Top 50 Charts", "Top 50 Songs", "assets/images/top50Channels.png"),

  Channels("The Line In Song", "Lyrics Special", "assets/images/TheLineinsong.png"),
   Channels("Latest Bollywood", "Latest Movie Songs", "assets/images/LatestsongsBollywood.png"),
  Channels("Kissan Radio", "Folk & Rural Music", "assets/images/kissanradio.png"),
  Channels("Classic Collection", "Classic Evergreen Songs", "assets/images/classicChannel.png"),
  Channels("90's Blockbuster", "90's Superhit Songs", "assets/images/90sBlockBustersong.png"),
  Channels("Telugu Love", "Telugu Romantic Songs", "assets/images/TeluguLoveSong.png"),
  Channels("Spidy Beats", "Superhero Theme Songs", "assets/images/spidyChannel.png"),
  Channels("Sad Vibes", "Heartbreak Collection", "assets/images/SadsongChannel.png"),

  Channels("Oops Music", "Fun & Viral Songs", "assets/images/OOpsChannels.png"),
  Channels("New Releases", "Fresh Music", "assets/images/NewRelease.png"),
  Channels("Latest Bollywood", "Latest Movie Songs", "assets/images/LatestsongsBollywood.png"),
  Channels("Kissan Radio", "Folk & Rural Music", "assets/images/kissanradio.png"),
  Channels("Classic Collection", "Classic Evergreen Songs", "assets/images/classicChannel.png"),
  Channels("90's Blockbuster", "90's Superhit Songs", "assets/images/90sBlockBustersong.png"),
    Channels("Oops Music", "Fun & Viral Songs", "assets/images/OOpsChannels.png"),
  Channels("New Releases", "Fresh Music", "assets/images/NewRelease.png"),
  Channels("Latest Bollywood", "Latest Movie Songs", "assets/images/LatestsongsBollywood.png"),

  


];
void searchSong(String value) {
  setState(() {
    filteredChannels = channelsList.where((element) {
      return element.channelName
          .toLowerCase()
          .contains(value.toLowerCase());
    }).toList();
  });
}
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final vm = context.read<ProfileViewmodel>();
    final authview = context.read<AuthViewModel>();
    print(channelsList[0].channelName);

    return Scaffold(
      body: Container(
        width: width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/authentication_backGround.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 15),

              /// Header
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) {
                          return Dialog(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: vm.imagePath != null
                                  ? Image.file(
                                      File(vm.imagePath!),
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
                      width:34,
                      height: 34,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: vm.imagePath != null
                            ? Image.file(File(vm.imagePath!), fit: BoxFit.cover)
                            : Image.asset(
                                "assets/images/girlprofile.png",
                                fit: BoxFit.cover,
                              ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Welcome!",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 19,
                        ),
                      ),
                      Consumer<ProfileViewmodel>(
                        builder: (context, vm, child) {
                          if (vm.isLoading) {
                            return CircularProgressIndicator();
                          }
                          return Text(
                            vm.profile?.username ?? "Name",
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight(400),
                                ),
                          );
                        },
                      ),
                    ],
                  ),

                  IconButton(
                    padding: EdgeInsets.only(bottom: 10),
                    onPressed: () {
                      context.push(Approutes.saveProfile);
                    },
                    icon: Image.asset(
                      "assets/images/pencil.png",
                      width: 18,
                      height: 18,
                    ),
                  ),

                  const Spacer(),

                  GestureDetector(
                    onTap: () {
                      context.push(Approutes.settingScreen);
                    },
                    child: Image.asset(
                      "assets/images/settings.png",
                      width: 22,
                      height: 22,
                    ),
                  ),

                  const SizedBox(width: 10),

                  GestureDetector(
                    onTap: () {},
                    child: Image.asset(
                      "assets/images/bell.png",
                      width: 22,
                      height: 22,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Listen to your",
                        style: Theme.of(context).textTheme.displayLarge
                            ?.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                      ),

                      Text(
                        "Favorite channels",
                        style: Theme.of(context).textTheme.displayLarge
                            ?.copyWith(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                      ),

                      const SizedBox(height: 20),

                      Center(child: CustomSearchBar(search: search,onSearch: searchSong,)
                              ),

                      const SizedBox(height: 20),
                   

                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount:  filteredChannels.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 1.99,
                            ),
                        itemBuilder: (context, index) {
                          return Material(
  color: Colors.transparent,
  child: InkWell(
    borderRadius: BorderRadius.circular(12),
    onTap: () {
      context.push(
        Approutes.channelName,
        extra: filteredChannels[index],
      );
    },
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [

          // Image
          Positioned.fill(
            child: Image.asset(
              filteredChannels[index].imageUrl,
              fit: BoxFit.cover,
            ),
          ),

          // Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.center,
                  colors: [
                    Colors.black54,
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // Channel Title
          Positioned(
            top: 12,
            left: 12,
            right: 12,
            child: Text(
              filteredChannels[index].channelName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    ),
  ),
);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
