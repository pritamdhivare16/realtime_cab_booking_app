import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:realtime_cab_booking_app/infrastructure/theme/colors.theme.dart';

import '../../../../infrastructure/theme/text.theme.dart';

class CustomDropdown2 extends StatefulWidget {
  final String? title;
  final String hintText;
  final List<Map<String, String>> items;
  final String? selectedId;
  final Function(String? id)? onChanged;
  final String? error;
  final bool disabled;

  final double? radius;
  final double? height;
  final double marginHorizontal;
  final Color? backgroundColor;
  final Color? borderColor;
  final bool enableBorder;

  final TextStyle? hintTextStyle;
  final TextStyle? titleTextStyle;

  /// 🔥 Called when dropdown opens
  final VoidCallback? onTap;

  const CustomDropdown2({
    super.key,
    this.title,
    required this.hintText,
    required this.items,
    this.selectedId,
    this.onChanged,
    this.error,
    this.disabled = false,
    this.radius,
    this.height,
    this.marginHorizontal = 0,
    this.backgroundColor,
    this.borderColor,
    this.enableBorder = true,
    this.hintTextStyle,
    this.titleTextStyle,
    this.onTap,
  });

  @override
  State<CustomDropdown2> createState() => _CustomDropdown2State();
}

class _CustomDropdown2State extends State<CustomDropdown2> {
  bool isOpen = false;

  String? get selectedText {
    try {
      return widget.items.firstWhere(
        (e) => e["id"] == widget.selectedId,
      )["name"];
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null && widget.title!.isNotEmpty)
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

        /// 🔥 MAIN CONTAINER (SAME AS TEXTFIELD)
        Container(
          margin: EdgeInsets.symmetric(horizontal: widget.marginHorizontal),
          height: widget.height ?? 50.h,
          decoration: BoxDecoration(
            color:
                widget.backgroundColor ??
                ColorsTheme.col1F2230.withOpacity(0.7),
            borderRadius: BorderRadius.circular(widget.radius ?? 15.r),
            border:
                widget.enableBorder
                    ? Border.all(
                      color: widget.borderColor ?? ColorsTheme.col282b33,
                      width: 1.0,
                    )
                    : null,
          ),
          child: Stack(
            children: [
              DropdownButtonHideUnderline(
                child: DropdownButton2<String>(
                  isExpanded: true,
                  value: widget.selectedId,
                  hint: Text(
                    selectedText ?? widget.hintText,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        widget.hintTextStyle ??
                        regularTextStyle(fontSize: 14.sp, color: Colors.grey),
                  ),
                  items:
                      widget.items.map((item) {
                        return DropdownMenuItem<String>(
                          value: item["id"],
                          child: Text(
                            item["name"]!,
                            style: regularTextStyle(
                              fontSize: 14.sp,
                              color: Colors.white,
                            ),
                          ),
                        );
                      }).toList(),
                  onChanged: widget.disabled ? null : widget.onChanged,
                  onMenuStateChange: (open) {
                    setState(() => isOpen = open);
                    if (open) widget.onTap?.call();
                  },
                  buttonStyleData: ButtonStyleData(
                    height: widget.height,
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    overlayColor: WidgetStateProperty.all(Colors.transparent),
                  ),
                  dropdownStyleData: DropdownStyleData(
                    maxHeight: 250,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.black,
                    ),
                  ),
                  iconStyleData: const IconStyleData(icon: SizedBox.shrink()),
                ),
              ),

              /// 🔽 SAME SUFFIX ICON FEEL
              Positioned(
                right: 12,
                top: 0,
                bottom: 0,
                child: IgnorePointer(
                  child: Icon(
                    isOpen
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: 22,
                    color: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
        ),

        /// ❌ ERROR TEXT (SAME STYLE)
        if (widget.error != null && widget.error!.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(left: 20.w, top: 4.h),
            child: Text(
              widget.error!,
              style: TextStyle(color: Colors.red, fontSize: 9.sp),
            ),
          ),
      ],
    );
  }
}
