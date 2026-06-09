class UserModel {
  final String email;
  final String uid;
  final String? name;
  final String? photoUrl;

  UserModel({
    required this.email, 
    required this.uid,
    this.name,
    this.photoUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json['email'],
      uid: json['uid'],
      name: json['name'],
      photoUrl: json['photoUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'uid': uid,
      'name': name,
      'photoUrl': photoUrl,
    };
  }
}
