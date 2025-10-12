import 'package:intl/intl.dart';

class SharedCode {
  static String toEEdMMMHHmm(DateTime date) {
    // Example: "Mon, 21 Jun 14:30"
    return DateFormat('EEE, d MMM HH:mm').format(date);
  }

  static String toEEdMMM(DateTime date) {
    // Example: "Mon, 21 Jun"
    return DateFormat('EEE, d MMM').format(date);
  }

  static String toMMMMyyyy(DateTime date) {
    // Example: "March 2025"
    return DateFormat('MMMM yyyy').format(date);
  }

  static String toHHmm(DateTime date) {
    // Example: "March 2025"
    return DateFormat('HH:mm').format(date);
  }
}