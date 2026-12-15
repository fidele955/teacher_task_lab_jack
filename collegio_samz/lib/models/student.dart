class Student {
  final int? id;
  final String studentId;
  final String firstName;
  final String lastName;
  final String gender;
  final String dateOfBirth;
  final String email;
  final String phone;
  final String className;
  final String academicYear;

  const Student({
    this.id,
    required this.studentId,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.dateOfBirth,
    required this.email,
    required this.phone,
    required this.className,
    required this.academicYear,
  });

  String get fullName => '$firstName $lastName';

  factory Student.fromJson(Map<String, dynamic> json) => Student(
        id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? ''),
        studentId: json['student_id']?.toString() ?? '',
        firstName: json['first_name']?.toString() ?? '',
        lastName: json['last_name']?.toString() ?? '',
        gender: json['gender']?.toString() ?? '',
        dateOfBirth: json['date_of_birth']?.toString() ?? '',
        email: json['email']?.toString() ?? '',
        phone: json['phone']?.toString() ?? '',
        className: json['class_name']?.toString() ?? '',
        academicYear: json['academic_year']?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        'student_id': studentId,
        'first_name': firstName,
        'last_name': lastName,
        'gender': gender,
        'date_of_birth': dateOfBirth,
        'email': email,
        'phone': phone,
        'class_name': className,
        'academic_year': academicYear,
      };

  Student copyWith({
    int? id,
    String? studentId,
    String? firstName,
    String? lastName,
    String? gender,
    String? dateOfBirth,
    String? email,
    String? phone,
    String? className,
    String? academicYear,
  }) =>
      Student(
        id: id ?? this.id,
        studentId: studentId ?? this.studentId,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        gender: gender ?? this.gender,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        className: className ?? this.className,
        academicYear: academicYear ?? this.academicYear,
      );
}
