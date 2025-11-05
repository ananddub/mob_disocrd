import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class FriendSearchCategoryWidget extends StatelessWidget {
  FriendSearchCategoryWidget({super.key});

  final ValueNotifier<int> selectedIndex = ValueNotifier<int>(0);

  final List<String> options = [
    "Recent",
    "People",
    "Media",
    "Pins",
    "Links",
    "Files",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double width = constraints.maxWidth / options.length;
          return Stack(
            children: [
              // Tabs Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(options.length, (index) {
                  return Expanded(
                    child: GestureDetector(
                      onTap: () {
                        selectedIndex.value = index;
                      },
                      child: Center(
                        child: ValueListenableBuilder<int>(
                          valueListenable: selectedIndex,
                          builder: (context, value, _) {
                            return Text(
                              options[index],
                              style: TextStyle(
                                color: value == index
                                    ? DiscordTheme.brand
                                    : DiscordTheme.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                fontFamily: AppFonts.ggsans,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                }),
              ),

              // Animated indicator
              Positioned.fill(
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: ValueListenableBuilder<int>(
                    valueListenable: selectedIndex,
                    builder: (context, value, _) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        curve: Curves.easeOut,
                        margin: EdgeInsets.only(left: width * value),
                        height: 3,
                        width: width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100.r),
                          color: DiscordTheme.brand,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
