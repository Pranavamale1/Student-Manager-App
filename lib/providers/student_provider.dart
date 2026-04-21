import 'package:flutter/material.dart';
import '../database/db_helper.dart';
import '../models/student.dart';

class StudentProvider extends ChangeNotifier {
  final DBHelper _dbHelper = DBHelper();

  List<Student> _students = [];

  List<Student> get students => _students;

  Future<void> loadStudents() async {
    _students = await _dbHelper.getAllStudents();
    notifyListeners();
  }

  Future<void> addStudent(Student student) async {
    await _dbHelper.insertStudent(student);
    await loadStudents();
  }

  // Updating Student
  Future<void> updateStudent(Student student) async {
    await _dbHelper.updateStudent(student);
    await loadStudents();
  }

  // Deleting Student
  Future<void> deleteStudent(int id) async {
    await _dbHelper.deleteStudent(id);
    await loadStudents();
  }
}
