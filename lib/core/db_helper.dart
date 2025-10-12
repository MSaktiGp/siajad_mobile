import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DbHelper {
  static final FirebaseAuth auth = FirebaseAuth.instance;
  static final FirebaseFirestore db = FirebaseFirestore.instance;

  static const baseUrl =
      'https://uzlgciijwoejhdlnpvtt.supabase.co/storage/v1/object/public';
  static final SupabaseClient supabaseDb = Supabase.instance.client;

  // Collections
  static const users = 'users';
  static const info = 'info';
  static const detail = 'detail';
  static const tasks = 'tasks';
  static const schedules = 'schedules';

  // Supabase Buckets
  static const profileBucket = 'profile';
  static const scheduleBucket = 'schedule';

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
      'Get motivation / reminders',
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

  // Generate task categories
  static List<String> generateTaskCategories() {
    return [
      'Paper',
      'Assignment',
      'Report',
      'Group Project',
      'Study',
      'Other',
    ];
  }

  // Generate task priorities
  static List<String> generateTaskPriorities() {
    return [
      'Urgent',
      'High',
      'Medium',
      'Low',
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

enum PomodoroSession {
  oneSession,
  twoSession,
  threeSession,
  fourSession;

  String get label {
    switch (this) {
      case PomodoroSession.oneSession:
        return '1 session (25m)';
      case PomodoroSession.twoSession:
        return '2 sessions (50m)';
      case PomodoroSession.threeSession:
        return '3 sessions (1h 15m)';
      case PomodoroSession.fourSession:
        return '4 sessions (1h 40m)';
    }
  }

  int get sessionCount {
    switch (this) {
      case PomodoroSession.oneSession:
        return 1;
      case PomodoroSession.twoSession:
        return 2;
      case PomodoroSession.threeSession:
        return 3;
      case PomodoroSession.fourSession:
        return 4;
    }
  }
}

enum BreakTime {
  fiveMinutes,
  tenMinutes,
  fifteenMinutes;

  String get label {
    switch (this) {
      case BreakTime.fiveMinutes:
        return '5 minutes';
      case BreakTime.tenMinutes:
        return '10 minutes';
      case BreakTime.fifteenMinutes:
        return '15 minutes';
    }
  }

  int get minutes {
    switch (this) {
      case BreakTime.fiveMinutes:
        return 5;
      case BreakTime.tenMinutes:
        return 10;
      case BreakTime.fifteenMinutes:
        return 15;
    }
  }
}

enum RepeatTask {
  in14Days,
  in7Days,
  in5Days,
  in3Days,
  in1Day,
  inDDay,
  custom;

  String get value {
    switch (this) {
      case RepeatTask.in14Days:
        return 'in14Days';
      case RepeatTask.in7Days:
        return 'in7Days';
      case RepeatTask.in5Days:
        return 'in5Days';
      case RepeatTask.in3Days:
        return 'in3Days';
      case RepeatTask.in1Day:
        return 'in1Day';
      case RepeatTask.inDDay:
        return 'inDDay';
      case RepeatTask.custom:
        return 'custom';
    }
  }

  String get label {
    switch (this) {
      case RepeatTask.in14Days:
        return '14 days before class starts';
      case RepeatTask.in7Days:
        return '7 days before class starts';
      case RepeatTask.in5Days:
        return '5 days before class starts';
      case RepeatTask.in3Days:
        return '3 days before class starts';
      case RepeatTask.in1Day:
        return '1 day before class starts';
      case RepeatTask.inDDay:
        return 'On the day of the class';
      case RepeatTask.custom:
        return 'Custom';
    }
  }

  DateTime getDate(DateTime deadline) {
    switch (this) {
      case RepeatTask.in14Days:
        return deadline.subtract(const Duration(days: 14));
      case RepeatTask.in7Days:
        return deadline.subtract(const Duration(days: 7));
      case RepeatTask.in5Days:
        return deadline.subtract(const Duration(days: 5));
      case RepeatTask.in3Days:
        return deadline.subtract(const Duration(days: 3));
      case RepeatTask.in1Day:
        return deadline.subtract(const Duration(days: 1));
      case RepeatTask.inDDay:
        return deadline;
      case RepeatTask.custom:
        return deadline;
    }
  }
}

enum CalendarType {
  day,
  week,
  month;
}

enum TimerMode {
  countdown,
  countingFromZero;

  String get value {
    switch (this) {
      case TimerMode.countdown:
        return 'countdown';
      case TimerMode.countingFromZero:
        return 'countingFromZero';
    }
  }
}
