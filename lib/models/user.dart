class User {
  final String id;
  final String name;
  final String email;
  final String userType; // 'patient' or 'doctor'
  final String? profileImage;
  final Map<String, dynamic>? doctorInfo;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.userType,
    this.profileImage,
    this.doctorInfo,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      userType: json['userType'] as String,
      profileImage: json['profileImage'] as String?,
      doctorInfo: json['doctorInfo'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'userType': userType,
      'profileImage': profileImage,
      'doctorInfo': doctorInfo,
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? userType,
    String? profileImage,
    Map<String, dynamic>? doctorInfo,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      userType: userType ?? this.userType,
      profileImage: profileImage ?? this.profileImage,
      doctorInfo: doctorInfo ?? this.doctorInfo,
    );
  }
}

class DoctorInfo {
  final String specialty;
  final String licenseNumber;
  final int yearsOfExperience;
  final String description;
  final String? cvPath;
  final String? licensePath;
  final List<String>? availableDays;
  final List<String>? availableHours;

  DoctorInfo({
    required this.specialty,
    required this.licenseNumber,
    required this.yearsOfExperience,
    required this.description,
    this.cvPath,
    this.licensePath,
    this.availableDays,
    this.availableHours,
  });

  factory DoctorInfo.fromJson(Map<String, dynamic> json) {
    return DoctorInfo(
      specialty: json['specialty'] as String,
      licenseNumber: json['licenseNumber'] as String,
      yearsOfExperience: json['yearsOfExperience'] as int,
      description: json['description'] as String,
      cvPath: json['cvPath'] as String?,
      licensePath: json['licensePath'] as String?,
      availableDays: (json['availableDays'] as List<dynamic>?)?.cast<String>(),
      availableHours:
          (json['availableHours'] as List<dynamic>?)?.cast<String>(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'specialty': specialty,
      'licenseNumber': licenseNumber,
      'yearsOfExperience': yearsOfExperience,
      'description': description,
      'cvPath': cvPath,
      'licensePath': licensePath,
      'availableDays': availableDays,
      'availableHours': availableHours,
    };
  }
}
