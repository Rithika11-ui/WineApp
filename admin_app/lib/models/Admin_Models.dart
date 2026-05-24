enum UserRole { admin, user }

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String phoneNumber;
  final String location;
  final String birthdate;
  final String gender;
  final UserRole role;
  final List<String> permissions;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.location,
    required this.birthdate,
    required this.gender,
    required this.role,
    this.permissions = const [],
  });

  bool get isAdmin => role == UserRole.admin;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      location: json['location'] ?? '',
      birthdate: json['birthdate'] ?? '',
      gender: json['gender'] ?? '',
      role: json['role'] == 'admin' ? UserRole.admin : UserRole.user,
      
    );
  }

  
  
}
