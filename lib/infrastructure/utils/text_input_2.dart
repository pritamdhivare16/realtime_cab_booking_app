import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:realtime_cab_booking_app/infrastructure/theme/text.theme.dart';

import '../../../../infrastructure/theme/colors.theme.dart';

class TextInput2 extends StatefulWidget {
  final TextEditingController controller;
  final bool textArea;
  final String? placeholder;
  final String? error;
  final String? coupontext;
  final int? textLimit;
  final VoidCallback? onSubmitEditing;
  final TextInputType keyboardType;
  final bool editable;
  final TextStyle? style;
  final TextStyle? textInputStyle;
  final bool multiline;
  final Widget? icon;
  final VoidCallback? onImageChange;
  final String? title;
  final bool? isCalender;
  final bool? preImg;
  final bool? posImg;
  final bool? isClock;

  final VoidCallback? onDropdown;
  final DateTime? minDate;
  final DateTime? maxDate;
  final bool secureTextEntry;
  final TextStyle? titleTextStyle;
  final VoidCallback? onPress;
  final TextCapitalization autoCapitalize;
  final bool verify;
  final VoidCallback? ontapVerify;
  final VoidCallback? onPresPos;
  final VoidCallback? onPresPosText;
  final String? dateType;
  final Color? borderColor;
  final Color? focusedBorderColor;

  final Color? containerColor;
  final Color? boxShadowColor;
  final int minLines;
  final int maxLines;
  final Widget? prefixIcon;
  final double? containerHeight;
  final double? width;
  final Color? placeHolderColor; // Placeholder color parameter
  final String? pImg;
  final String? poImg;
  final String? dontAllowRegex;
  final TextStyle? hintstyle;
  final bool? posText;
  final String? poText;

  // NEW: Added onChanged callback
  final Function(String)? onChanged;
  final bool? autoUppercase;

  final double? borderRadius;
  final double? borderWidth;

  const TextInput2({
    super.key,
    this.pImg,
    this.poImg,
    this.placeHolderColor,
    required this.controller,
    this.textArea = false,
    this.placeholder,
    this.error,
    this.prefixIcon,
    this.coupontext,
    this.textLimit,
    this.onSubmitEditing,
    this.keyboardType = TextInputType.text,
    this.editable = true,
    this.style,
    this.textInputStyle,
    this.multiline = false,
    this.icon,
    this.onImageChange,
    this.title,
    this.isCalender,
    this.isClock = false,
    this.preImg,
    this.posImg,
    this.onDropdown,
    this.minDate,
    this.maxDate,
    this.secureTextEntry = false,
    this.titleTextStyle,
    this.onPress,
    this.onPresPos,
    this.ontapVerify,
    this.autoCapitalize = TextCapitalization.none,
    this.verify = false,
    this.dateType,
    this.borderColor,
    this.containerColor,
    this.boxShadowColor,
    this.maxLines = 1,
    this.minLines = 1,
    this.containerHeight,
    this.width,
    this.dontAllowRegex,
    this.hintstyle,
    this.posText,
    this.poText,
    this.onPresPosText,
    this.onChanged, // NEW: Added parameter
    this.autoUppercase = false,
    this.borderRadius,
    this.borderWidth,
    this.focusedBorderColor,
  });

  @override
  _TextInput2State createState() => _TextInput2State();
}

class _TextInput2State extends State<TextInput2> {
  bool _eye = true;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  late FocusNode _focusNode;
  bool _isFocused = false;

  Future<void> _pickDate() async {
    DateTime initialDate = DateTime.now();
    DateTime firstDate = widget.minDate ?? DateTime(1900);
    DateTime lastDate = widget.maxDate ?? DateTime(2100);

    if (widget.dateType == "past") {
      lastDate = DateTime.now();
    } else if (widget.dateType == "future") {
      firstDate = DateTime.now();
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      widget.controller.text = DateFormat('yyyy-MM-dd').format(picked);
      // NEW: Trigger onChanged when date is picked
      if (widget.onChanged != null) {
        widget.onChanged!(widget.controller.text);
      }
    }
  }

  Future<void> pickTime() async {
    TimeOfDay initialTime = TimeOfDay.now();

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: initialTime,
    );

    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });

      // Convert TimeOfDay → formatted string
      final now = DateTime.now();
      final selectedDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        picked.hour,
        picked.minute,
      );

      widget.controller.text = DateFormat('HH:mm').format(selectedDateTime);
      // OR use 'hh:mm a' for AM/PM

      // Trigger onChanged callback
      if (widget.onChanged != null) {
        widget.onChanged!(widget.controller.text);
      }
    }
  }

  @override
  void initState() {
    super.initState();

    _focusNode = FocusNode();

    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPress,
      child: SizedBox(
        width: widget.width ?? double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.title != null)
              Column(
                children: [
                  Text(
                    widget.title!,
                    style:
                        widget.titleTextStyle ??
                        semiBoldManropeTextStyle(
                          fontSize: dimen12,
                          color: ColorsTheme.col949aa8,
                        ).copyWith(letterSpacing: 1.5),
                  ),
                  SizedBox(height: 6),
                ],
              ),
            Container(
              height: widget.containerHeight ?? 50.h,
              padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 0.h),
              decoration: BoxDecoration(
                color:
                    widget.containerColor ??
                    ColorsTheme.col1F2230.withOpacity(0.7),
                borderRadius: BorderRadius.circular(
                  widget.borderRadius ?? 15.r,
                ),
                boxShadow:
                    widget.boxShadowColor == null ||
                            widget.boxShadowColor == Colors.transparent
                        ? []
                        : [
                          BoxShadow(
                            color: widget.boxShadowColor!.withOpacity(0.4),
                            blurRadius: 1,
                            offset: const Offset(0, 0),
                          ),
                        ],
                border: Border.all(
                  width: widget.borderWidth ?? 1.0,
                  color:
                      _isFocused
                          ? ColorsTheme
                              .colee523a38 // 👈 typing/focused color
                          : (widget.borderColor ?? ColorsTheme.col282b33),
                ),
              ),
              child: Stack(
                children: [
                  Center(
                    child: TextField(
                      controller: widget.controller,
                      keyboardType: widget.keyboardType,
                      expands: widget.maxLines > 1,
                      maxLines: widget.maxLines > 1 ? null : widget.maxLines,
                      minLines: widget.maxLines > 1 ? null : widget.minLines,
                      maxLength: widget.textLimit,
                      obscureText: widget.secureTextEntry ? _eye : false,
                      style:
                          widget.textInputStyle ??
                          mediumTextStyle(
                            fontSize: dimen14,
                            color: Colors.white,
                          ),
                      onEditingComplete: widget.onSubmitEditing,
                      // NEW: Added onChanged callback
                      onChanged: widget.onChanged,
                      inputFormatters: [
                        if (widget.autoUppercase == true) AutoUppercase(),

                        // NoPasteFormatter(), // Prevent pasting via keyboard shortcuts
                        // if (widget.keyboardType == TextInputType.number)
                        //   FilteringTextInputFormatter.digitsOnly, FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                        if (widget.keyboardType == TextInputType.number) ...[
                          FilteringTextInputFormatter.digitsOnly,
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d*'),
                          ),
                        ],
                        if (widget.keyboardType ==
                            TextInputType.visiblePassword)
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z0-9\s]'),
                          ), // Allowing space
                        if (widget.keyboardType == TextInputType.emailAddress)
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z0-9@._\s-]'),
                          ), // Allowing space
                        if (widget.keyboardType == TextInputType.name)
                          FilteringTextInputFormatter.allow(
                            RegExp(r'[a-zA-Z\s]'),
                          ),
                        if (widget.keyboardType == TextInputType.text)
                          FilteringTextInputFormatter.allow(
                            RegExp(
                              r"[a-zA-Z0-9\s'\-!@#\$%\^&\*\(\)_\+\=\[\]\{\};:,.<>?\/|`~]",
                            ), // Allow letters, numbers, spaces, apostrophes, hyphens, and special symbols
                          ),

                        if (widget.dontAllowRegex != null)
                          FilteringTextInputFormatter.deny(
                            RegExp(widget.dontAllowRegex!),
                          ),
                      ],
                      enabled: widget.editable,
                      textCapitalization: widget.autoCapitalize,
                      textAlignVertical: TextAlignVertical.center,
                      focusNode: _focusNode,
                      decoration: InputDecoration(
                        // focusedBorder: OutlineInputBorder(
                        //   borderSide: BorderSide(
                        //     color:
                        //         widget.focusedBorderColor ?? Colors.transparent,
                        //     width: widget.borderWidth ?? 1.0,
                        //   ),
                        // ),
                        isCollapsed:
                            false, // 👈 KEY: removes default internal padding
                        isDense: true,
                        prefixIcon:
                            widget.prefixIcon != null
                                ? Padding(
                                  padding: EdgeInsets.only(
                                    left: 5.w,
                                    // right: 5.w,
                                    // top: 10.h,
                                  ),
                                  child: widget.prefixIcon,
                                )
                                : null,
                        prefixIconConstraints: BoxConstraints(
                          minWidth: 15.w,
                          minHeight: 20.h,
                        ),

                        // prefixIcon: widget.prefixIcon,
                        border: const OutlineInputBorder(
                          borderSide: BorderSide.none,
                        ),
                        hintText: widget.placeholder,
                        hintStyle:
                            widget.hintstyle ??
                            regularTextStyle(
                              color:
                                  widget.placeHolderColor ??
                                  Colors
                                      .grey, // Uses user-provided placeholder color
                              fontSize: dimen13,
                            ),
                        counterText: "",
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: widget.preImg == true ? 40.w : 10.w,
                        ),
                      ),
                    ),
                  ),
                  if (widget.secureTextEntry)
                    Positioned(
                      right: 8.w,
                      // top: 5.h,
                      bottom: -2.h,
                      child: IconButton(
                        icon: Icon(
                          _eye ? Icons.visibility_off : Icons.visibility,
                          color: Colors.grey,
                          size: 18.h,
                        ),
                        onPressed: () => setState(() => _eye = !_eye),
                      ),
                    ),
                  if (widget.isCalender == true)
                    Positioned(
                      top: 0.h,
                      right: 8.w,
                      bottom: 0.0.h,
                      child: IconButton(
                        icon: Icon(
                          Icons.calendar_month,
                          color: Colors.black,
                          size: 26.h,
                        ),
                        onPressed: _pickDate,
                      ),
                    ),
                  if (widget.isClock == true)
                    Positioned(
                      top: 0.h,
                      right: 0.w,
                      bottom: 0.0.h,
                      child: IconButton(
                        icon: Icon(
                          Icons.watch_later_outlined,
                          color: Colors.black,
                          size: 26.h,
                        ),
                        onPressed: pickTime,
                      ),
                    ),
                  if (widget.preImg == true && widget.pImg != null)
                    Positioned(
                      left: 6.w,
                      top: 0.h,
                      bottom: 0.h,
                      child: Row(
                        children: [
                          Image.asset(widget.pImg!, height: 20.h, width: 20.w),
                          SizedBox(width: 5.w),
                          Container(
                            height: 25.h,
                            width: 1.w,
                            decoration: BoxDecoration(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  if (widget.posImg == true && widget.poImg != null)
                    Positioned(
                      right: 6.w,
                      top: 0.h,
                      bottom: 0.h,
                      child: GestureDetector(
                        onTap: widget.onPresPos,
                        child: Image.asset(
                          widget.poImg!,
                          height: 20.h,
                          width: 20.w,
                        ),
                      ),
                    ),
                  if (widget.posText == true && widget.poText != null)
                    Positioned(
                      right: 6.w,
                      top: 11.h,
                      bottom: 0.h,
                      child: GestureDetector(
                        onTap: widget.onPresPosText,
                        child: Text(
                          widget.poText ?? 'verify'.tr,
                          style: mediumTextStyle(
                            fontSize: 10.sp,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (widget.error != null && widget.error!.isNotEmpty)
              Text(
                widget.error!,
                style: TextStyle(color: Colors.red, fontSize: 9.sp),
              ),
          ],
        ),
      ),
    );
  }
}

class AutoUppercase extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    return newValue.copyWith(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
