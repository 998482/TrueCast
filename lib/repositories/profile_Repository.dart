import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:soundapplication/model/profileModel.dart';
import 'package:soundapplication/services/firebase_service.dart';

class ProfileRepository {
  final ImagePicker picker = ImagePicker();
  final FirebaseService _database = FirebaseService();
  Future<void> saveProfile(ProfileModel user) async {
    await _database.saveProfile(user);
  }

  Future<File?> getImage() async {
    // Pick an image.
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      return File(image.path);
    } else {
      return null;
    }
  }

  Future<ProfileModel?> get_Profile(String uid) async {
    return await _database.getProfile(uid);
  }
}
