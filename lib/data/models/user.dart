 class UserModel{
  final int id;
  final String name;
  final String email;
  final String? photoUrl;
  final bool isActive;
  final int roleId;
  final String roleName;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.isActive,
    required this.roleId,
    required this.roleName,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      photoUrl: json['user_photo'],
      isActive: json['is_active'] ?? true,
      roleId: json['role_id'],
      roleName: json['role']['name'],
    );
  }
}