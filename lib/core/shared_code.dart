import 'package:intl/intl.dart';

class SharedCode {
  static String toEEdMMM(DateTime date) {
    // Example: "Mon, 21 Jun"
    return DateFormat('EEE, d MMM').format(date);
  }
}