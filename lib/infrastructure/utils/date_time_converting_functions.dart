import 'package:intl/intl.dart';

class DateTimeConvertingFunctions{

  static formattedTime(String createdDate) {
    if(createdDate.isNotEmpty){
      DateTime dateTime = DateTime.parse(createdDate).toLocal();
      var dateLocal = dateTime;
      DateTime timestamp = dateLocal;
      DateTime now = DateTime.now();
      Duration difference = now.difference(timestamp);
      return formatTimeAgo(difference);
    }else{
      return "";
    }
  }

  static String formatTimeAgo(Duration difference) {
    if (difference.inSeconds < 60) {
      return "${difference.inSeconds} second${difference.inSeconds == 1 ? '' : 's'} ";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'}";
    } else if (difference.inHours < 24) {
      return "${difference.inHours} hour${difference.inHours == 1 ? '' : 's'}";
    } else if (difference.inDays < 7) {
      return "${difference.inDays} day${difference.inDays == 1 ? '' : 's'}";
    } else if (difference.inDays < 30) {
      int weeks = (difference.inDays / 7).floor();
      return "$weeks week${weeks == 1 ? '' : 's'}";
    } else if (difference.inDays < 365) {
      int months = (difference.inDays / 30).floor();
      return "$months month${months == 1 ? '' : 's'} ";
    } else {
      int years = (difference.inDays / 365).floor();
      return "$years year${years == 1 ? '' : 's'}";
    }
  }


  static String getTime(utcTime) {
    if (utcTime != null && utcTime.isNotEmpty) {
      DateTime dateTime = DateTime.parse(utcTime).toLocal(); // Convert UTC time to local time
      String formattedTime = DateFormat('dd MMM yyyy, hh:mm a').format(dateTime); // Format as hh:mm AM/PM
      return formattedTime;
    } else {
      return "00:00"; // Return default time if utcTime is null or empty
    }
  }

  static String getConvertedDateWithDay(utcTime) {
    if (utcTime != null && utcTime.isNotEmpty) {
      DateTime date = DateFormat('dd-MM-yyyy').parse(utcTime);
      String formattedTime = DateFormat('dd MMM yyyy').format(date);
      return formattedTime;
    } else {
      return "00:00";
    }
  }

  static String getConvertedDateWithDayWithHours(String utcTime) {
    if (utcTime != null && utcTime.isNotEmpty) {
      // Parse the input date and time
      DateTime date = DateTime.parse(utcTime);
      // Format the date and time as desired
      String formattedTime = DateFormat('dd MMM yyyy, h:mm a').format(date);
      return formattedTime;
    } else {
      return "00:00";
    }
  }
}