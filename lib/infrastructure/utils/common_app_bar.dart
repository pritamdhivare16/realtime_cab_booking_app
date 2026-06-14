import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:realtime_cab_booking_app/infrastructure/theme/colors.theme.dart';
import 'package:realtime_cab_booking_app/infrastructure/theme/text.theme.dart';
import 'package:realtime_cab_booking_app/res.dart';
// Make sure to import your Res class/file
// import 'package:trade_way/core/res.dart';  // ← uncomment & adjust

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;

  final bool isHomeAppBar;
  final VoidCallback? onTapLogo;
  final Widget? centerWidget;

  // Social + Notification icons (only for home appbar)
  final bool showSocialIcons;
  final VoidCallback? onTapWhatsApp;
  final VoidCallback? onTapYouTube;
  final VoidCallback? onTapNotification;
  final int? notificationCount; // for red badge (null = no badge)

  // Old action buttons (like/comment/send)
  final bool showActionBtns;
  final bool showCancelBtn;
  final VoidCallback? onTapLike;
  final VoidCallback? onTapSend;
  final VoidCallback? onTapCancel;
  final VoidCallback? onTapCmt;
  final RxBool? isLiked;

  // Extra / Edit / Search / History (keeping your original ones)
  final bool showExtraAction;
  final VoidCallback? onTapExtraAction;
  // final IconData? extraActionIcon;
  final String? extraActionText;
  final Color? extraActionIconColor;
  final Widget? extraActionTextWidget;

  final bool showEditIcon;
  final VoidCallback? onTapEdit;

  final bool showSearchIcon;
  final VoidCallback? onTapSearch;

  final bool showHistory;
  final VoidCallback? onTapHistory;
  final bool noBack;
  const CommonAppBar({
    super.key,
    required this.title,
    this.onBack,
    this.isHomeAppBar = false,
    this.onTapLogo,
    this.centerWidget,
    this.showSocialIcons = false,
    this.onTapWhatsApp,
    this.onTapYouTube,
    this.onTapNotification,
    this.notificationCount,
    this.showActionBtns = false,
    this.showCancelBtn = false,
    this.onTapLike,
    this.onTapSend,
    this.onTapCmt,
    this.isLiked,
    this.showExtraAction = false,
    this.onTapExtraAction,
    // this.extraActionIcon,
    this.extraActionText,
    this.extraActionIconColor,
    this.extraActionTextWidget,
    this.showEditIcon = false,
    this.onTapEdit,
    this.showSearchIcon = false,
    this.onTapSearch,
    this.showHistory = false,
    this.onTapHistory,
    this.noBack = false,
    this.onTapCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: ColorsTheme.col0B1437,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light, // ✅ iOS → black icons
      ),
      child: Container(
        decoration: BoxDecoration(
          color: ColorsTheme.col0e1016,
          // border: Border(
          //   bottom: BorderSide(
          //     color: ColorsTheme.colFFFFFF.withOpacity(0.4),
          //     width: 0.2.w,
          //   ),
          // ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ── LEFT SIDE ──
                if (isHomeAppBar)
                  GestureDetector(
                    onTap: onTapLogo ?? () {},
                    child: Image.asset(
                      Res.homeLogo, // ← your logo asset
                      height: 32.h,
                      fit: BoxFit.contain,
                    ),
                  )
                else ...[
                  if (!noBack)
                    GestureDetector(
                      onTap: onBack ?? () => Navigator.pop(context),
                      child: Icon(
                        Icons.arrow_back_rounded,
                        size: 26.r,
                        color: ColorsTheme.col94A3B8,
                      ),
                    ),
                  if (!noBack) SizedBox(width: 16.w),
                  if (title.isNotEmpty)
                    Text(
                      title,
                      style: extraboldBricolageTextStyle(
                        fontSize: dimen18,
                        color: ColorsTheme.colF3F0EC,
                      ),
                    ),
                ],

                // Center content (mostly useful in home mode)
                if (isHomeAppBar && centerWidget != null) ...[
                  SizedBox(width: 10.w),
                  centerWidget!,
                  const Spacer(),
                ] else
                  const Spacer(),

                // ── RIGHT SIDE ──
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ── Social + Notification Icons (Home only) ──
                    if (isHomeAppBar && showSocialIcons) ...[
                      // WhatsApp
                      // WhatsApp
                      GestureDetector(
                        onTap: onTapWhatsApp,
                        child: Container(
                          height: 30.h,
                          width: 30.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Image.asset(Res.waIcon, fit: BoxFit.fill),
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),

                      // YouTube
                      GestureDetector(
                        onTap: onTapYouTube,
                        child: Container(
                          height: 30.h,
                          width: 30.w,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Image.asset(
                              Res.ytIcon,
                              // height: 18.h,
                              // width: 18.w,
                              fit: BoxFit.fill,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10.w),

                      // Notification Bell
                      GestureDetector(
                        onTap: onTapNotification,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              height: 36.h,
                              width: 36.w,
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E293B),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Image.asset(
                                  Res.bell,
                                  height: 18.h,
                                  width: 18.w,
                                ),
                              ),
                            ),

                            // Badge
                            if (notificationCount != null &&
                                notificationCount! > 0)
                              Positioned(
                                right: 6.w,
                                top: 6.h,
                                child: Container(
                                  padding: EdgeInsets.all(2.r),
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle,
                                  ),
                                  constraints: BoxConstraints(
                                    minWidth: 1.r,
                                    minHeight: 1.r,
                                  ),
                                  // child: Text(
                                  //   '$notificationCount',
                                  //   style: mediumTextStyle(
                                  //     fontSize: dimen10,
                                  //     color: Colors.white,
                                  //   ),
                                  // ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(width: 6.w),
                    ],

                    // ── Your original icons (if needed) ──
                    if (showSearchIcon) ...[
                      GestureDetector(
                        onTap: onTapSearch,
                        child: Icon(
                          Icons.search_rounded,
                          size: 28.r,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 20.w),
                    ],

                    if (showHistory) ...[
                      GestureDetector(
                        onTap: onTapHistory,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 8.h,
                          ),
                          decoration: BoxDecoration(
                            color: ColorsTheme.col373737,
                            border: Border.all(color: Colors.white70),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            "History",
                            style: mediumTextStyle(
                              fontSize: 13.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                    ],

                    if (showActionBtns) ...[
                      GestureDetector(
                        onTap: onTapLike,
                        child: Obx(
                          () => Icon(
                            (isLiked?.value ?? false)
                                ? Icons.favorite
                                : Icons.favorite_border_rounded,
                            color: ColorsTheme.col239DD6,
                            size: 28.r,
                          ),
                        ),
                      ),
                      SizedBox(width: 20.w),
                    ],
                    if (showCancelBtn) ...[
                      GestureDetector(
                        onTap: () {
                          if (onTapCancel != null) {
                            onTapCancel!(); // ✅ CALL IT
                          } else {
                            Get.back();
                          }
                        },
                        child: Icon(
                          Icons.close,
                          color: Colors.grey,
                          size: 20.0,
                        ),
                      ),
                      SizedBox(width: 20.w),
                    ],

                    // You can add more icons here if needed (edit, extra, etc.)
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(80.h);
}
