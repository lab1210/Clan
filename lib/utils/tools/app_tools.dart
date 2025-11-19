import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class AppTools {
  static Future<DateTime?> selectDate({
    required BuildContext context,
    required DateTime? selectedDate,
    DateTime? lastDate,
  }) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: lastDate ?? DateTime(2100),
    );

    return pickedDate;
  }

  static String formatSelectDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static void copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
  }

  static String formatDate(String date) {
    // Define the input format that matches your JSON date strings
    DateFormat inputFormat = DateFormat('dd-MM-yyyy');

    // Parse the date string using the correct input format
    DateTime dateTime = inputFormat.parse(date);

    // Format it to the desired output format: Jan 12, 2023
    return DateFormat('MMM dd, yyyy').format(dateTime);
  }

// Alternative approach if you're unsure about the input format
  static String formatDateFlexible(String date) {
    DateTime? dateTime; // Make it nullable

    // Try different possible input formats
    List<String> possibleFormats = [
      'MM-dd-yyyy',
      'dd-MM-yyyy',
      'yyyy-MM-dd',
      'MM/dd/yyyy',
      'dd/MM/yyyy'
    ];

    for (String format in possibleFormats) {
      try {
        dateTime = DateFormat(format).parse(date);
        break;
      } catch (e) {
        continue;
      }
    }

    if (dateTime == null) {
      throw FormatException('Unable to parse date: $date');
    }

    return DateFormat('dd-MM-yyyy').format(dateTime);
  }
}
