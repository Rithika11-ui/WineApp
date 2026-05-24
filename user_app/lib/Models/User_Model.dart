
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

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.location,
    required this.birthdate,
    required this.gender,
    required this.role,
  });

  bool get isAdmin => role == UserRole.admin;

  factory UserModel.fromMap(Map<String, dynamic> data) {
    return UserModel(
      uid: data['uid'] ?? '',
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      phoneNumber: data['phoneNumber'] ?? '',
      location: data['location'] ?? '',
      birthdate: data['birthdate'] ?? '',
      gender: data['gender'] ?? '',
      role: data['role'] == 'admin' ? UserRole.admin : UserRole.user,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'location': location,
      'birthdate': birthdate,
      'gender': gender,
      'role': role.name,
    };
  }
}
