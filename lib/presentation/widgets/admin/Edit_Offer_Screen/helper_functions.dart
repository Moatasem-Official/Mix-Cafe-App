import 'dart:io';

import 'package:flutter/material.dart';
import '../../../../data/services/cloudinary/cloudinary_services.dart';

class HelperFunctions {
  static void pickDateTime(
    BuildContext context,
    DateTime selectedDate,
    Function(DateTime) updateSelectedDate,
  ) async {
    final mainColor = const Color.fromARGB(255, 165, 101, 56);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) => Theme(
        data: ThemeData(primaryColor: mainColor),
        child: child!,
      ),
    );

    if (pickedDate == null) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(selectedDate),
      builder: (context, child) => Theme(
        data: ThemeData(primaryColor: mainColor),
        child: child!,
      ),
    );

    if (pickedTime == null) return;

    updateSelectedDate(
      DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      ),
    );
  }

  static bool saveForm(GlobalKey<FormState> formKey) {
    return formKey.currentState?.validate() ?? false;
  }
}
