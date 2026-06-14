import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Btn extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  final double? fontSize;
  final Color? fontColor;

  final double? borderWidth;
  final Color? borderColor;

  final Color? backgroundColor;
  final Gradient? gradient;

  final TextStyle? textStyle;
  final double? verticalPadding;
  final double? horizontalPadding;

  final double? borderRadius;
  final bool isLoading;
  final double? width;

  final Widget? icon;
  final bool isDisabled;

  final List<BoxShadow>? boxShadow;

  const Btn({
    super.key,
    required this.text,
    required this.onTap,
    this.fontSize,
    this.fontColor,
    this.borderWidth,
    this.borderColor,
    this.backgroundColor,
    this.gradient,
    this.textStyle,
    this.verticalPadding,
    this.horizontalPadding,
    this.borderRadius,
    this.isLoading = false,
    this.width,
    this.icon,
    this.isDisabled = false,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    final radius = (borderRadius ?? 8).r;

    final isBtnDisabled = isDisabled || isLoading;

    return Opacity(
      opacity: isBtnDisabled ? 0.6 : 1,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          borderRadius: BorderRadius.circular(radius),
          onTap: isBtnDisabled ? null : onTap,
          child: Container(
            width: width ?? double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding ?? 20.w,
              vertical: verticalPadding ?? 12.h,
            ),
            decoration: BoxDecoration(
              color: gradient == null ? (backgroundColor ?? Colors.blue) : null,
              gradient: gradient,
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(
                color: borderColor ?? Colors.transparent,
                width: borderWidth ?? 0,
              ),
              boxShadow:
                  boxShadow ??
                  [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
            ),
            child: Center(
              child:
                  isLoading
                      ? SizedBox(
                        height: 18.h,
                        width: 18.h,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            fontColor ?? Colors.white,
                          ),
                        ),
                      )
                      : Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (icon != null) ...[icon!, SizedBox(width: 8.w)],
                          Text(
                            text,
                            textAlign: TextAlign.center,
                            style:
                                textStyle ??
                                TextStyle(
                                  fontSize: fontSize ?? 14.sp,
                                  color: fontColor ?? Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
            ),
          ),
        ),
      ),
    );
  }
}
