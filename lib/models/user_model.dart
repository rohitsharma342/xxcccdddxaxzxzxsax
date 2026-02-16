class UserModel {
  final String id;
  String name;
  String email;
  String phone;
  String profileImage;
  String address;
  bool isLoggedIn;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone = '',
    this.profileImage = '',
    this.address = '',
    this.isLoggedIn = false,
  });
}