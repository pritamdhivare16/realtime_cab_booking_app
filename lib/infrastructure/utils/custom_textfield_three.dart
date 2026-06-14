// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:trade_way/infrastructure/theme/colors.theme.dart';
// import 'package:trade_way/infrastructure/theme/text.theme.dart';

// import 'package:get/get.dart';

// // ignore: must_be_immutable
// class CustomTextFeild extends StatefulWidget {
//   final TextEditingController controller;
//   final String hinttext;
//   final TextInputType textinputtype;
//   final String? Function(String?)? validator;
//   final bool readOnly;
//   final int? length;
//   final int? lengthAtBottom;
//   final int? maxLines;
//   final Function(String val)? onTextChange;
//   final VoidCallback? onTap;
//   final Widget? prefixIcon;
//   final Widget? suffixIcon;
//   final bool enableUpperCase;
//   final bool enableBorder;
//   final bool enableUnderline;
//   final Function(String)? onFeildSubmitted;
//   final double marginHorizontal;
//   final double? height;
//   final double? width;
//   final bool unfocusOnTapOutside;
//   final double radius;
//   final Color? backgroundColor;
//   final Color hintColor;
//   final String regex;
//   final String title;
//   final bool enableShadow;
//   final Color borderColor;
//   final String? error;
//   final TextStyle hintstyle;
//   final TextStyle? textStyle;
//   final Color calendarIconColor;
//   final Color clockIconColor;
//   final bool isPassword;
//   final EdgeInsetsGeometry? titlePadding;
//   final TextStyle? titleStyle;
//   final EdgeInsetsGeometry? contentPadding;

//   /// Date picker
//   final bool isCalendar;
//   final DateTime? firstDate;
//   final DateTime? lastDate;

//   /// Time picker
//   final bool isTime;
//   final bool is24HourFormat;

//   /// Verify button
//   final bool showVerifyButton;
//   final bool isVerified;
//   final VoidCallback? onVerifyTap;

//   final bool isFuture;

//   const CustomTextFeild({
//     Key? key,
//     required this.controller,
//     required this.onTextChange,
//     this.hintstyle = const TextStyle(fontSize: 14, color: Colors.grey),
//     this.hinttext = '',
//     this.validator,
//     this.readOnly = false,
//     this.length,
//     this.prefixIcon,
//     this.textinputtype = TextInputType.text,
//     this.enableUpperCase = false,
//     this.onTap,
//     this.suffixIcon,
//     this.unfocusOnTapOutside = true,
//     this.onFeildSubmitted,
//     this.marginHorizontal = 0,
//     this.height,
//     this.width,
//     this.radius = 6,
//     this.lengthAtBottom,
//     this.maxLines = 1,
//     this.backgroundColor = Colors.black,
//     this.hintColor = Colors.white,
//     this.enableBorder = false,
//     this.enableUnderline = false,
//     this.enableShadow = false,
//     this.regex = '',
//     this.title = '',
//     this.borderColor = Colors.white60,
//     this.error,
//     this.isPassword = false,
//     this.contentPadding,
//     this.titlePadding,
//     this.titleStyle,
//     this.textStyle,
//     this.calendarIconColor = Colors.grey,
//     this.clockIconColor = Colors.grey,
//     this.isCalendar = false,
//     this.firstDate,
//     this.lastDate,
//     this.isTime = false,
//     this.is24HourFormat = false,
//     this.showVerifyButton = false,
//     this.isVerified = false,
//     this.onVerifyTap,
//     this.isFuture = false,
//   }) : super(key: key);

//   @override
//   State<CustomTextFeild> createState() => _CustomTextFeildState();
// }

// class _CustomTextFeildState extends State<CustomTextFeild> {
//   bool _obscureText = true;

//   /// Improved Date Picker
//   Future<void> _selectDate(BuildContext context) async {
//     final DateTime now = DateTime.now();

//     DateTime calculatedFirstDate;

//     if (widget.firstDate != null) {
//       calculatedFirstDate = widget.firstDate!;
//     } else if (widget.isFuture) {
//       calculatedFirstDate = now;
//     } else {
//       calculatedFirstDate = DateTime(1900);
//     }

//     final DateTime calculatedLastDate = widget.lastDate ?? DateTime(2100);

//     DateTime initialDate = now;

//     if (calculatedFirstDate.isAfter(now)) {
//       initialDate = calculatedFirstDate;
//     }

//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: initialDate,
//       firstDate: calculatedFirstDate,
//       lastDate: calculatedLastDate,
//       initialEntryMode: DatePickerEntryMode
//           .calendarOnly, // this is used to remove edit option for date
//       barrierDismissible: false, // you will not be able to press outside
//       builder: (context, child) {
//         return WillPopScope(
//           onWillPop: () async {
//             Fluttertoast.showToast(msg: "Please select date or press Cancel");
//             return false; // Prevent back button close
//           },
//           child: child!,
//         );
//       },
//     );
//     Fluttertoast.cancel();
//     if (picked != null) {
//       final formattedDate =
//           "${picked.day.toString().padLeft(2, '0')}/"
//           "${picked.month.toString().padLeft(2, '0')}/"
//           "${picked.year}";

//       widget.controller.text = formattedDate;
//       widget.onTextChange?.call(formattedDate);
//     }
//   }

//   /// Time Picker
//   Future<void> _selectTime(BuildContext context) async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       barrierDismissible: false, // ADD THIS
//       initialTime: TimeOfDay.now(),
//       builder: (context, child) {
//         return WillPopScope(
//           // ADD THIS
//           onWillPop: () async {
//             Fluttertoast.showToast(msg: "Please select time or press Cancel");
//             return false; // Prevent back button close
//           },
//           child: MediaQuery(
//             data: MediaQuery.of(
//               context,
//             ).copyWith(alwaysUse24HourFormat: widget.is24HourFormat),
//             child: child!,
//           ),
//         );
//       },
//     );
//     Fluttertoast.cancel();
//     if (picked != null) {
//       final formattedTime = picked.format(context);
//       widget.controller.text = formattedTime;
//       widget.onTextChange?.call(formattedTime);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.find<SignUpController>();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         if (widget.title.isNotEmpty)
//           Padding(
//             padding:
//                 widget.titlePadding ?? EdgeInsets.only(left: 20.w, bottom: 5.h),
//             child: Text(
//               widget.title,
//               style:
//                   widget.titleStyle ??
//                   boldTextStyle(fontSize: 14.sp, color: Colors.white60),
//             ),
//           ),
//         Container(
//           margin: EdgeInsets.symmetric(horizontal: widget.marginHorizontal),
//           height: widget.height,
//           width: widget.width,
//           decoration: BoxDecoration(
//             color: widget.backgroundColor,
//             borderRadius: BorderRadius.circular(widget.radius),
//             border: widget.enableBorder
//                 ? Border.all(color: widget.borderColor, width: 1.2)
//                 : null,
//             boxShadow: widget.enableShadow
//                 ? [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.25),
//                       blurRadius: 6,
//                       offset: const Offset(0, 3),
//                     ),
//                   ]
//                 : null,
//           ),
//           child: TextFormField(
//             controller: widget.controller,
//             readOnly: widget.isCalendar || widget.isTime
//                 ? true
//                 : widget.readOnly,
//             obscureText: widget.isPassword ? _obscureText : false,
//             maxLines: widget.maxLines,
//             maxLength: widget.lengthAtBottom,
//             keyboardType: widget.textinputtype,
//             style:
//                 widget.textStyle ??
//                 regularTextStyle(fontSize: 14.sp, color: Colors.black),
//             validator: widget.validator,
//             onChanged: widget.onTextChange,
//             onFieldSubmitted: widget.onFeildSubmitted,
//             cursorColor: Colors.grey,
//             onTap: () {
//               if (widget.isCalendar) {
//                 _selectDate(context);
//               } else if (widget.isTime) {
//                 _selectTime(context);
//               } else {
//                 widget.onTap?.call();
//               }
//             },
//             onTapOutside: (_) {
//               if (widget.unfocusOnTapOutside) {
//                 FocusScope.of(context).unfocus();
//               }
//             },
//             inputFormatters: (widget.isCalendar || widget.isTime)
//                 ? []
//                 : [
//                     LengthLimitingTextInputFormatter(widget.length),
//                     if (widget.regex.isNotEmpty)
//                       FilteringTextInputFormatter.allow(RegExp(widget.regex)),
//                     widget.enableUpperCase
//                         ? UpperCaseTextFormatter()
//                         : LowerCaseTextFormatter(),
//                   ],
//             decoration: InputDecoration(
//               contentPadding:
//                   widget.contentPadding ??
//                   REdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
//               prefixIcon: widget.prefixIcon,
//               suffixIcon: widget.showVerifyButton
//                   ? Obx(() {
//                       bool isLoading = false;

//                       if (widget.controller == controller.phoneController) {
//                         isLoading =
//                             controller.isSendingPhoneOtp.value ||
//                             controller.isVerifyingPhone.value;
//                       } else if (widget.controller ==
//                           controller.emailController) {
//                         isLoading =
//                             controller.isSendingEmailOtp.value ||
//                             controller.isVerifyingEmail.value;
//                       }

//                       return GestureDetector(
//                         onTap: isLoading ? null : widget.onVerifyTap,
//                         child: Container(
//                           padding: EdgeInsets.symmetric(
//                             horizontal: 12.w,
//                             vertical: 13.h,
//                           ),
//                           child: isLoading
//                               ? Text(
//                                   "Please wait...",
//                                   style: TextStyle(
//                                     color: Colors.grey,
//                                     fontSize: 12.sp,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 )
//                               : Text(
//                                   widget.isVerified ? "Verified" : "Verify",
//                                   style: TextStyle(
//                                     color: widget.isVerified
//                                         ? Colors.green
//                                         : Colors.red,
//                                     fontSize: 12.sp,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                         ),
//                       );
//                     })
//                   : widget.isPassword
//                   ? IconButton(
//                       icon: Icon(
//                         _obscureText ? Icons.visibility_off : Icons.visibility,
//                         size: 18,
//                         color: Colors.grey,
//                       ),
//                       onPressed: () =>
//                           setState(() => _obscureText = !_obscureText),
//                     )
//                   : widget.isCalendar
//                   ? IconButton(
//                       icon: Icon(
//                         Icons.calendar_today,
//                         size: 18,
//                         color: widget.calendarIconColor,
//                       ),
//                       onPressed: () => _selectDate(context),
//                     )
//                   : widget.isTime
//                   ? IconButton(
//                       icon: Icon(
//                         Icons.access_time,
//                         size: 18,
//                         color: widget.clockIconColor,
//                       ),
//                       onPressed: () => _selectTime(context),
//                     )
//                   : widget.suffixIcon,
//               hintText: widget.hinttext,
//               hintStyle: widget.hintstyle,
//               border: InputBorder.none,
//             ),
//           ),
//         ),
//         if (widget.error != null && widget.error!.isNotEmpty)
//           Padding(
//             padding: EdgeInsets.only(left: 20.w, top: 4.h),
//             child: Text(
//               widget.error!,
//               style: TextStyle(color: Colors.red, fontSize: 9.sp),
//             ),
//           ),
//       ],
//     );
//   }
// }

// /// FORMATTERS

// class LowerCaseTextFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(
//     TextEditingValue oldValue,
//     TextEditingValue newValue,
//   ) {
//     return newValue;
//   }
// }

// class UpperCaseTextFormatter extends TextInputFormatter {
//   @override
//   TextEditingValue formatEditUpdate(
//     TextEditingValue oldValue,
//     TextEditingValue newValue,
//   ) {
//     return TextEditingValue(
//       text: newValue.text.toUpperCase(),
//       selection: newValue.selection,
//     );
//   }
// }
