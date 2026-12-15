import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/student.dart';

class ApiException implements Exception {
  final String message;
  const ApiException(this.message);
  @override
  String toString() => message;
}

class ApiService {
  ApiService({this.baseUrl});
  final String? baseUrl;

  final List<Student> _students = [
    const Student(
      id: 1,
      studentId: 'SAM-2026-001',
      firstName: 'Amina',
      lastName: 'Diallo',
      gender: 'Female',
      dateOfBirth: '2008-04-12',
      email: 'amina.diallo@samz.edu',
      phone: '+220 701 2345',
      className: 'SS 2A',
      academicYear: '2026/2027',
    ),
    const Student(
      id: 2,
      studentId: 'SAM-2026-014',
      firstName: 'Lamin',
      lastName: 'Jallow',
      gender: 'Male',
      dateOfBirth: '2007-09-23',
      email: 'lamin.jallow@samz.edu',
      phone: '+220 389 1120',
      className: 'SS 3B',
      academicYear: '2026/2027',
    ),
    const Student(
      id: 3,
      studentId: 'SAM-2026-032',
      firstName: 'Fatou',
      lastName: 'Njie',
      gender: 'Female',
      dateOfBirth: '2009-01-08',
      email: 'fatou.njie@samz.edu',
      phone: '+220 552 7731',
      className: 'SS 1C',
      academicYear: '2026/2027',
    ),
  ];

  Future<List<Student>> getStudents() async {
    if (baseUrl == null || baseUrl!.isEmpty) return List.of(_students);
    final response = await http.get(Uri.parse('$baseUrl/get_students.php'));
    return _decodeList(response);
  }

  Future<Student> createStudent(Student student) async {
    if (baseUrl == null || baseUrl!.isEmpty) {
      if (_students.any((item) => item.studentId == student.studentId)) {
        throw const ApiException('A student with this ID already exists.');
      }
      final created = student.copyWith(id: _nextId());
      _students.insert(0, created);
      return created;
    }
    final response = await http.post(
      Uri.parse('$baseUrl/create_student.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(student.toJson()),
    );
    return _decodeStudent(response);
  }

  Future<Student> updateStudent(Student student, {bool replace = true}) async {
    if (baseUrl == null || baseUrl!.isEmpty) {
      final index = _students.indexWhere((item) => item.id == student.id);
      if (index == -1) throw const ApiException('Student record not found.');
      _students[index] = student;
      return student;
    }
    final endpoint = replace ? 'update_student.php' : 'patch_student.php';
    final response = await (replace ? http.put : http.patch)(
      Uri.parse('$baseUrl/$endpoint?id=${student.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(student.toJson()),
    );
    return _decodeStudent(response);
  }

  Future<void> deleteStudent(int id) async {
    if (baseUrl == null || baseUrl!.isEmpty) {
      _students.removeWhere((item) => item.id == id);
      return;
    }
    final response = await http.delete(
      Uri.parse('$baseUrl/delete_student.php?id=$id'),
    );
    _checkResponse(response);
  }

  int _nextId() =>
      (_students
          .map((item) => item.id ?? 0)
          .fold<int>(0, (max, id) => id > max ? id : max)) +
      1;

  List<Student> _decodeList(http.Response response) {
    _checkResponse(response);
    final data = jsonDecode(response.body);
    final items = data is List ? data : data['data'] as List;
    return items
        .map((item) => Student.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  Student _decodeStudent(http.Response response) {
    _checkResponse(response);
    final data = jsonDecode(response.body);
    final student = data is Map && data['data'] is Map ? data['data'] : data;
    return Student.fromJson(Map<String, dynamic>.from(student));
  }

  void _checkResponse(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      var message = 'Server request failed (${response.statusCode}).';
      try {
        final data = jsonDecode(response.body);
        if (data is Map && data['message'] != null) {
          message = data['message'].toString();
        }
      } catch (_) {
        // Use the status message when the server does not return JSON.
      }
      throw ApiException(message);
    }
  }
}
