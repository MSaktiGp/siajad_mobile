import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DbHelper {
  static final FirebaseAuth auth = FirebaseAuth.instance;
  static final FirebaseFirestore db = FirebaseFirestore.instance;

  // Collections
  static const users = 'users';
  static const info = 'info';
  static const detail = 'detail';

  // Generate semester 1 until 16
  static List<String> generateSemesters() {
    return List<String>.generate(16, (index) => 'Semester ${index + 1}');
  }

  // Generate study sessions options
  static List<String> generateStudySessions() {
    return [
      'Morning',
      'Afternoon',
      'Evening',
      'Midnight',
    ];
  }

  // Generate study time options
  static List<String> generateStudyTimes() {
    return ['< 1 hour', '1-2 hours', '2-4 hours', '>4 hours'];
  }

  // Generate study style options
  static List<String> generateStudyStyles() {
    return [
      'Studying alone',
      'Group study',
      'Watching videos / online courses',
      'Reading books / notes',
    ];
  }

  // Generate main goal options
  static List<String> generateMainGoals() {
    return [
      'Create study schedules',
      'Avoid late assignments',
      'Focus during study',
      'Collaborate with friends',
      'Get motivation / reminders'
    ];
  }

  // Generate AI style options
  static List<String> generateAIStyles() {
    return [
      'Serious & Professional',
      'Relaxed & Friendly',
      'Humorous & Entertaining',
      'Motivator / Firm',
    ];
  }
}

enum OftenProcrastinate {
  yes,
  sometimes,
  no;

  String get label {
    switch (this) {
      case OftenProcrastinate.yes:
        return 'Yes';
      case OftenProcrastinate.sometimes:
        return 'Sometimes';
      case OftenProcrastinate.no:
        return 'No';
    }
  }
}
