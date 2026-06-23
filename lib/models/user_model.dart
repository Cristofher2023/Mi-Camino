/// Modelo de Usuario
class User {
  final String userId;
  final String email;
  final String fullName;
  final String? profilePhotoUrl;
  final DateTime dateOfBirth;
  final String gender;
  final String diagnosis;
  final DateTime createdAt;
  final DateTime? updatedAt;

  User({
    required this.userId,
    required this.email,
    required this.fullName,
    this.profilePhotoUrl,
    required this.dateOfBirth,
    required this.gender,
    required this.diagnosis,
    required this.createdAt,
    this.updatedAt,
  });

  /// Calcula la edad del usuario
  int get age {
    final today = DateTime.now();
    return today.year - dateOfBirth.year;
  }

  /// Convierte a JSON
  Map<String, dynamic> toJson() => {
    'userId': userId,
    'email': email,
    'fullName': fullName,
    'profilePhotoUrl': profilePhotoUrl,
    'dateOfBirth': dateOfBirth.toIso8601String(),
    'gender': gender,
    'diagnosis': diagnosis,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
  };

  /// Crea desde JSON
  factory User.fromJson(Map<String, dynamic> json) => User(
    userId: json['userId'] as String,
    email: json['email'] as String,
    fullName: json['fullName'] as String,
    profilePhotoUrl: json['profilePhotoUrl'] as String?,
    dateOfBirth: DateTime.parse(json['dateOfBirth'] as String),
    gender: json['gender'] as String,
    diagnosis: json['diagnosis'] as String,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: json['updatedAt'] != null
        ? DateTime.parse(json['updatedAt'] as String)
        : null,
  );
}
