
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/colors.theme.dart';
import '../theme/text.theme.dart';

class CommonFunction {
  static String greetingMessage() {
    var timeNow = DateTime.now().hour;
    if (timeNow <= 12) {
      return 'Good Morning';
    } else if ((timeNow > 12) && (timeNow <= 16)) {
      return 'Good Afternoon';
    } else if ((timeNow > 16) && (timeNow < 20)) {
      return 'Good Evening';
    } else {
      return 'Hello';
    }
  }

  static keyboardDismiss(context) {
    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus) {
      currentFocus.unfocus();
    }
  }

  static getHeight() {
    if (Get.height <= 300) {
      return Get.height * 0.65;
    } else if (Get.height <= 400 && Get.height > 300) {
      return Get.height * 0.5;
    } else if (Get.height <= 500 && Get.height > 400) {
      return Get.height * 0.4;
    } else if (Get.height <= 600 && Get.height > 500) {
      return Get.height * 0.35;
    } else if (Get.height <= 700 && Get.height > 600) {
      return Get.height * 0.3;
    } else if (Get.height <= 800 && Get.height > 700) {
      return Get.height * 0.25;
    } else if (Get.height <= 900 && Get.height > 800) {
      return Get.height * 0.25;
    } else if (Get.height <= 1000 && Get.height > 900) {
      return Get.height * 0.2;
    } else if (Get.height <= 1100 && Get.height > 1000) {
      return Get.height * 0.2;
    } else if (Get.height <= 1200 && Get.height > 1100) {
      return Get.height * 0.18;
    } else if (Get.height > 1200) {
      return Get.height * 0.15;
    } else {
      return 200;
    }
  }

  static getRatioHeight() {
    if (Get.height <= 300) {
      return 1.05;
    } else if (Get.height <= 400 && Get.height > 300) {
      return 1.25;
    } else if (Get.height <= 500 && Get.height > 400) {
      return 1.25;
    } else if (Get.height <= 600 && Get.height > 500) {
      return 0.75;
    } else if (Get.height <= 700 && Get.height > 600) {
      return 0.75;
    } else if (Get.height <= 800 && Get.height > 700) {
      return 0.75;
    } else if (Get.height <= 900 && Get.height > 800) {
      return 0.8;
    } else if (Get.height <= 1000 && Get.height > 900) {
      return 0.9;
    } else if (Get.height <= 1100 && Get.height > 1000) {
      return 0.10;
    } else if (Get.height <= 1200 && Get.height > 1100) {
      return 0.99;
    } else if (Get.height > 1200) {
      return 0.12;
    } else {
      return 0.13;
    }
  }

  static Future<File?> pickImage(ImageSource imageType) async {
    final picker = ImagePicker();

    final pickedFile =
        await picker.pickImage(source: imageType, imageQuality: 50);

    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }

  static getDeviceType() {
    if (GetPlatform.isAndroid) {
      return 'android';
    } else if (GetPlatform.isIOS) {
      return 'ios';
    } else {
      return 'unknown';
    }
  }

  static Future<void> showPermissionDeniedDialog(
      BuildContext context, String permissionName) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button to dismiss
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Permission Denied',
            style: regularTextStyle(
                fontSize: dimen24, color: ColorsTheme.colBlack),
          ),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(
                  'The $permissionName permission is permanently denied.',
                  style: regularTextStyle(
                      fontSize: dimen14, color: ColorsTheme.colBlack),
                ),
                Text(
                  'Please enable it from the app settings.',
                  style: regularTextStyle(
                      fontSize: dimen14, color: ColorsTheme.colBlack),
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Open Settings'),
              onPressed: () async {
                Navigator.of(context).pop();
                await openAppSettings();
              },
            ),
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Get.back();
              },
            ),
          ],
        );
      },
    );
  }



  static String removeHtmlTags(String htmlText) {
    final RegExp exp = RegExp(r'<[^>]*>', multiLine: true, caseSensitive: true);
    return htmlText.replaceAll(exp, '');
  }

  static String setDateFormatWithDayDateMonth(String? isoDateString) {
    if (isoDateString == null || isoDateString.isEmpty) {
      return ""; // Return an empty string or a default value
    }

    try {
      // Parse the ISO date string to a DateTime object
      DateTime parsedDate = DateTime.parse(isoDateString);

      // Format the date to "dd-MMM-yyyy"
      String formattedDate = DateFormat("dd-MMM-yyyy").format(parsedDate);

      return formattedDate;
    } catch (e) {
      print("Error parsing date: $e"); // Log the error for debugging
      return ""; // Return an empty string or a default value on error
    }
  }

  static String formatDateToDayMonthYear(DateTime date) {
    final DateFormat formatter = DateFormat('dd MMM yyyy');
    return formatter.format(date);
  }

  static String formatDateToYMD(DateTime dateTime) {
    return "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}";
  }

  static String formatDateToYMDTime(DateTime dateTime) {
    return "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}T${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}:${dateTime.second.toString().padLeft(2, '0')}";
  }

  static String convertTo12HourFormat(String inputDate) {
    // Helper function to parse date strings
    DateTime? parseDate(String dateString) {
      try {
        // Try parsing as ISO 8601 format
        return DateTime.parse(dateString);
      } catch (_) {
        try {
          // Fallback to custom format
          return DateFormat("MM/dd/yyyy HH:mm:ss").parse(dateString);
        } catch (_) {
          return null; // Return null if parsing fails
        }
      }
    }

    // Parse the input date string into a DateTime object
    DateTime? dateTime = parseDate(inputDate);

    // Return an empty string if parsing fails
    if (dateTime == null) {
      return "";
    }

    // Format the DateTime object to the desired 12-hour format
    String formattedTime = DateFormat("hh:mm a").format(dateTime);

    return formattedTime;
  }

  static int calculateAge(String birthDateString) {
    // Parse the input string into a DateTime object
    DateTime birthDate = DateTime.parse(birthDateString);
    DateTime today = DateTime.now();

    // Calculate the age
    int age = today.year - birthDate.year;

    // Adjust for the month and day not being reached yet this year
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }

    return age;
  }

  static String formatDob(String dob) {
    if (dob.isEmpty) return ""; // Return empty string if dob is null or empty

    try {
      // Parse the input string to a DateTime object
      DateTime parsedDate = DateTime.parse(dob);

      // Format the DateTime object to 'dd/MM/yyyy'
      return DateFormat("dd/MM/yyyy").format(parsedDate);
    } catch (e) {
      // Return the raw dob if parsing fails
      return dob;
    }
  }

  static String calculateTimeDifference(
      String departureTime, String arrivalTime) {
    // Define a helper function to parse date strings
    DateTime? parseDate(String dateString) {
      try {
        // Try parsing as ISO 8601 format
        return DateTime.parse(dateString);
      } catch (_) {
        try {
          // Fallback to custom format
          return DateFormat("MM/dd/yyyy HH:mm:ss").parse(dateString);
        } catch (_) {
          return null; // Return null if parsing fails
        }
      }
    }

    // Parse the input date strings into DateTime objects
    DateTime? departureDateTime = parseDate(departureTime);
    DateTime? arrivalDateTime = parseDate(arrivalTime);

    // Return an error message if parsing fails
    if (departureDateTime == null || arrivalDateTime == null) {
      return "Invalid Input";
    }

    // Calculate the time difference and ensure it's positive
    Duration difference = (departureDateTime.isAfter(arrivalDateTime))
        ? departureDateTime.difference(arrivalDateTime)
        : arrivalDateTime.difference(departureDateTime);

    // Extract hours and minutes from the difference
    int hours = difference.inHours;
    int minutes = difference.inMinutes % 60;

    // Return the formatted time difference
    return "${hours.toString().padLeft(2, '0')}h ${minutes.toString().padLeft(2, '0')} min";
  }

  static String formatToDayDateTime(String inputDate) {
    // Parse the input date string into a DateTime object
    DateTime dateTime = DateTime.parse(inputDate);

    // Format the DateTime object to the desired format
    String formattedDate =
        DateFormat("EEE | dd MMM yyyy hh:mm a").format(dateTime);

    return formattedDate;
  }

  static String getAbbreviatedMonth(DateTime date) {
    try {
      return DateFormat.MMM().format(date);
    } catch (e) {
      return "";
    }
  }

  static String formatToDayDate(DateTime dateTime) {
    // Format for day abbreviation, date, month abbreviation, and year
    String day = DateFormat('EEE').format(dateTime); // Sat
    String date = DateFormat('dd MMM yyyy').format(dateTime); // 09 Nov 2024

    return '$date';
  }

  static String formatDateToReadableString(String dateTimeString) {
    DateTime inputDate;

    try {
      // Try parsing the first format
      inputDate = DateFormat("MM/dd/yyyy HH:mm:ss").parse(dateTimeString);
    } catch (e) {
      try {
        // Try parsing the second format
        inputDate = DateFormat("yyyy-MM-ddTHH:mm:ss").parse(dateTimeString);
      } catch (e) {
        // Handle parsing failure
        return "";
        // throw FormatException("Invalid date format: $dateTimeString");
      }
    }

    // Format the date to the desired output
    String formattedDate = DateFormat("EEE | dd MMM yyyy").format(inputDate);

    return formattedDate;
  }

  static String formatDateYMD(String dateString) {
    try {
      DateTime dateTime = DateTime.parse(dateString);
      String formattedDate =
          '${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}';
      return formattedDate;
    } catch (e) {
      return "";
    }
  }

  static String removeMillisecondsAndTimezone(String dateTime) {
    DateTime parsedDate = DateTime.parse(dateTime);
    return parsedDate.toIso8601String().split('.').first;
  }

  static String formatDateToWeekdayAndDay(String dateTimeString) {
    // Parse the input string into a DateTime object
    DateTime dateTime = DateTime.parse(dateTimeString);

    // Format the date as 'EEE, d'
    String formattedDate = DateFormat('EEE, d').format(dateTime);

    return formattedDate;
  }

  static double calculateRefundableAmount(
      double ticketPrice, int cancellationCharge, int cancellationChargeType) {
    double refundableAmount = 0.0;

    // If cancellation charge type is 1 (Amount)
    if (cancellationChargeType == 1) {
      refundableAmount = ticketPrice -
          cancellationCharge; // Subtract cancellation charge amount
    }
    // If cancellation charge type is 2 (Percentage)
    else if (cancellationChargeType == 2) {
      refundableAmount = ticketPrice -
          (ticketPrice *
              (cancellationCharge /
                  100)); // Subtract percentage of ticket price
    }

    return refundableAmount.toPrecision(2);
  }

  static double calculateRefundableAmountPercentage(
      double ticketPrice, double refundableAmount) {
    return ((refundableAmount / ticketPrice) * 100)
        .toPrecision(2); // Calculate the percentage of refundable amount
  }

  static String convertDurationToHoursMinutes(int durationInMinutes) {
    int hours = durationInMinutes ~/ 60; // Integer division for hours
    int minutes = durationInMinutes % 60; // Remainder for minutes
    return '${hours}h:${minutes}m';
  }

  static int determineAgeGroup(String dob) {
    final DateTime currentDate = DateTime.now();
    final DateTime birthDate = DateTime.parse(dob);
    final int age = currentDate.year -
        birthDate.year -
        ((currentDate.month < birthDate.month ||
                (currentDate.month == birthDate.month &&
                    currentDate.day < birthDate.day))
            ? 1
            : 0);

    if (age >= 18) {
      return 1; // Adult
    } else if (age >= 2) {
      return 2; // Child
    } else {
      return 3; // Infant
    }
  }

  static String formatDateTime(DateTime dateTime) {
    // Convert to IST (UTC+5:30)
    dateTime = dateTime.toUtc().add(const Duration(hours: 5, minutes: 30));

    String formattedDate = DateFormat('dd/MM/yyyy').format(dateTime);
    String time = DateFormat('hh:mm a').format(dateTime);

    return '$formattedDate | $time';
  }

  static String _getDaySuffix(int day) {
    if (day >= 11 && day <= 13) {
      return 'th';
    }
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  static String convertToISTDateTime(String? utcTimestamp,
      {bool isDate = true}) {
    if (utcTimestamp == null || utcTimestamp.isEmpty) return "";

    // Parse the UTC timestamp
    DateTime utcDateTime = DateTime.parse(utcTimestamp);

    // Convert to IST manually by adding 5 hours 30 minutes
    DateTime istDateTime = utcDateTime.add(Duration(hours: 5, minutes: 30));

    return isDate
        ? DateFormat('dd/MM/yyyy')
            .format(istDateTime) // Date format: DD-MM-YYYY
        : DateFormat('hh:mm a')
            .format(istDateTime); // Time format: 12-hour with AM/PM
  }

  bottomSheetHeight(length) {
    if (Get.height < 670) {
      if (length == 0) {
        return Get.height * 0.27;
      }
      if (length == 1) {
        return Get.height * 0.27;
      } else if (length == 2) {
        return Get.height * 0.29;
      } else if (length == 3) {
        return Get.height * 0.37;
      } else if (length < 6) {
        return Get.height * 0.47;
      } else {
        Get.height;
      }
    } else {
      if (length == 0) {
        return Get.height * 0.22;
      }
      if (length == 1) {
        return Get.height * 0.22;
      } else if (length == 2) {
        return Get.height * 0.24;
      } else if (length == 3) {
        return Get.height * 0.32;
      } else if (length < 6) {
        return Get.height * 0.42;
      } else {
        Get.height;
      }
    }
  }

  static launchPhoneDialer(String phoneNumber) async {
    final Uri _phoneUrl = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunch(_phoneUrl.toString())) {
      await launch(_phoneUrl.toString());
    } else {
      throw 'Could not launch $phoneNumber';
    }
  }
}
