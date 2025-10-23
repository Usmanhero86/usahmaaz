class ProfileModel {
  final String id;
  final String email;
  final String role;
  final String createdAt;
  final String updatedAt;

  ProfileModel({
    required this.id,
    required this.email,
    required this.role,
    required this.createdAt,
    required this.updatedAt,
  });

  // Factory constructor for creating ProfileModel from JSON
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['_id']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      role: json['role']?.toString() ?? '',
      createdAt: json['createdAt']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? '',
    );
  }

  // Convert ProfileModel to JSON
  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'email': email,
      'role': role,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
    };
  }

  // Empty profile
  static ProfileModel empty() => ProfileModel(
    id: '',
    email: '',
    role: '',
    createdAt: '',
    updatedAt: '',
  );

  // Helper methods
  bool get isAdmin => role == 'admin';
  bool get isCustomer => role == 'customer';

  String get formattedDate {
    try {
      final date = DateTime.parse(createdAt);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return createdAt;
    }
  }

  String get displayRole {
    switch (role) {
      case 'admin':
        return 'Administrator';
      case 'customer':
        return 'Customer';
      default:
        return 'User';
    }
  }

  @override
  String toString() {
    return 'ProfileModel(id: $id, email: $email, role: $role)';
  }
}