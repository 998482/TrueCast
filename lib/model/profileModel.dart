class ProfileModel {
  final String? username;
  final String? email;
  final String? address;
  final String? mobileno;
  final String? uid;
  ProfileModel(
    this.username,
    this.email,
    this.address,
    this.mobileno,
    this.uid,
  );
  Map<String, dynamic> map() {
    final data = <String, dynamic>{};

    if (username != null) data["username"] = username;
    if (email != null) data["email"] = email;
    if (address != null) data["address"] = address;
    if (mobileno != null) data["mobileno"] = mobileno;
    if (uid != null) data["uid"] = uid;
    return data;
  }
        factory ProfileModel.fromMap(Map<String, dynamic> map) {
    return ProfileModel(
      map["username"] ?? "",
      map["email"] ?? "",
      map["address"] ?? "",
      map["mobileno"] ?? "",
      map["uid"] ?? "",
    );
  }
}
