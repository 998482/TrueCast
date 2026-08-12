import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:soundapplication/model/profileModel.dart';
import 'package:soundapplication/model/user_model.dart';
import 'package:soundapplication/repositories/profile_Repository.dart';

class ProfileViewmodel extends ChangeNotifier {
  final ProfileRepository profileRepo = ProfileRepository();
  String? error;
  bool isLoading = false;
  File? profileImage;
  ProfileModel? profile;
  String? imagePath;

  Future<String?> addProfile(ProfileModel user) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();
      await profileRepo.saveProfile(user);
      profile = user;
      return "Profile Saved";
    } on FirebaseException catch (e) {
      error = e.message ?? "Something went wrong";

      return "Failed";
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> getProfileImage() async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();
      final image = await profileRepo.getImage();
      if (image != null) {
         imagePath=image!.path;
        profileImage = image;
      }
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<ProfileModel?> getUser(String uid) async {
    try {
      isLoading = true;
      notifyListeners();
      error = null;
      profile = await profileRepo.get_Profile(uid);
      return profile;
    } catch (e) {
      error = e.toString();
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
