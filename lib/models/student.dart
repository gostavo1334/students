class Student {
  final int? id;
  final String name;
  final String major;
  final double gpa;
  final String email;
  final String phone;
  final String image;

  Student({
    this.id,
    required this.name,
    required this.major,
    required this.gpa,
    required this.email,
    required this.phone,
    required this.image,
  });

  /// Convert JSON from Supabase into a Student object
  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'] ?? '',
      major: json['major'] ?? '',
      gpa: (json['gpa'] as num).toDouble(),
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      image: json['image'] ?? '',
    );
  }

  /// Convert Student object into JSON for Supabase
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'major': major,
      'gpa': gpa,
      'email': email,
      'phone': phone,
      'image': image,
    };
  }

  /// Create a copy with updated values (useful for editing)
  Student copyWith({
    int? id,
    String? name,
    String? major,
    double? gpa,
    String? email,
    String? phone,
    String? image,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      major: major ?? this.major,
      gpa: gpa ?? this.gpa,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      image: image ?? this.image,
    );
  }

  @override
  String toString() {
    return 'Student(id: $id, name: $name, major: $major, gpa: $gpa)';
  }
}
