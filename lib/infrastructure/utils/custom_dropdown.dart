import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:realtime_cab_booking_app/infrastructure/theme/colors.theme.dart';

import '../../../../infrastructure/theme/text.theme.dart';

class DropdownTextFieldWithTitle extends StatefulWidget {
  final String? title;
  final String hintText;
  final List<Map<String, String>> items;
  final String? selectedId;
  final Function(String? id)? onChanged;
  final String? error;
  final bool disabled;

  final double radius;
  final double? height;
  final double marginHorizontal;
  final Color backgroundColor;
  final Color borderColor;
  final bool enableBorder;

  final TextStyle? hintTextStyle;
  final TextStyle? titleTextStyle;

  /// 🔥 Called when dropdown opens
  final VoidCallback? onTap;

  const DropdownTextFieldWithTitle({
    super.key,
    this.title,
    required this.hintText,
    required this.items,
    this.selectedId,
    this.onChanged,
    this.error,
    this.disabled = false,
    this.radius = 6,
    this.height = 50,
    this.marginHorizontal = 0,
    this.backgroundColor = Colors.white,
    this.borderColor = Colors.black26,
    this.enableBorder = true,
    this.hintTextStyle,
    this.titleTextStyle,
    this.onTap,
  });

  @override
  State<DropdownTextFieldWithTitle> createState() =>
      _DropdownTextFieldWithTitleState();
}

class _DropdownTextFieldWithTitleState
    extends State<DropdownTextFieldWithTitle> {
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
          Padding(
            padding: EdgeInsets.only(left: 0.w, bottom: 5.h),
            child: Text(
              widget.title!,
              style:
                  widget.titleTextStyle ??
                  regularTextStyle(
                    fontSize: dimen14,
                    color: ColorsTheme.col94A3B8,
                  ),
            ),
          ),

        /// 🔥 MAIN CONTAINER (SAME AS TEXTFIELD)
        Container(
          margin: EdgeInsets.symmetric(horizontal: widget.marginHorizontal),
          height: widget.height,
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: BorderRadius.circular(widget.radius),
            border:
                widget.enableBorder
                    ? Border.all(color: widget.borderColor, width: 0.5)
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
                    isOpen ? Icons.arrow_drop_up : Icons.arrow_drop_down,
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
