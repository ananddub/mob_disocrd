import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class FriendRequestToggleCustom extends StatelessWidget {
  final ValueNotifier<int> valueNotifier;

  const FriendRequestToggleCustom({super.key, required this.valueNotifier});

  @override
  Widget build(BuildContext context) {
    double itemWidth = 160.w;
    double height = 40.h;
    const Color indicatorColor = DiscordTheme.backgroundDark;

    return ValueListenableBuilder<int>(
      valueListenable: valueNotifier,
      builder: (context, value, _) {
        return Center(
          child: Container(
            width: itemWidth * 2,
            height: height,
            decoration: BoxDecoration(
              color: DiscordTheme.backgroundDarker,
              borderRadius: BorderRadius.circular(100.r),
            ),
            child: Stack(
              children: [
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  left: value == 0 ? 4.w : itemWidth - 4.w,
                  bottom: 3.h,
                  child: Container(
                    width: itemWidth,
                    height: 35.h,
                    decoration: BoxDecoration(
                      color: indicatorColor,
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                  ),
                ),

                Row(
                  children: [
                    _buildOption(
                      context,
                      index: 0,
                      label: "Received",
                      isActive: value == 0,
                      onTap: () => valueNotifier.value = 0,
                    ),
                    _buildOption(
                      context,
                      index: 1,
                      label: "Sent",
                      isActive: value == 1,
                      onTap: () => valueNotifier.value = 1,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOption(
    BuildContext context, {
    required int index,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox.expand(
          child: Container(
            alignment: Alignment.center,
            height: double.infinity,
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: isActive ? Colors.white : Colors.white54,
                fontSize: 16.sp,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
              ),
              child: Text(label),
            ),
          ),
        ),
      ),
    );
  }
}
