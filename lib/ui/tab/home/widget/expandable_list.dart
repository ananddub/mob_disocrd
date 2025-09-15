import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/foundation/key.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_fonts.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/models/text_group/text_group.dart';
import 'package:mob_disocrd/ui/tab/home/provider/server.dart';

class ExpandableList extends ConsumerWidget {
  final TextGroup gruop;
  const ExpandableList({required this.gruop});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return FutureBuilder(
      future: getTextChannel(gruop.id), // Replace with your actual future
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else {
          final item = snapshot.data!;
          return Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              title: Text(
                gruop.topic ?? "",
                style: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              visualDensity: VisualDensity(vertical: -4),
              trailing: const SizedBox.shrink(),
              showTrailingIcon: true,
              initiallyExpanded: true,
              children: [
                for (var i = 0; i < item.length; i++)
                  Padding(
                    padding: EdgeInsets.only(
                      left: 20.w,
                      bottom: i == item.length - 1 ? 0 : 10.h,
                    ),
                    child: titlewidget(item[i].topic ?? ""),
                  ),
              ],
            ),
          );
        }
      },
    );
  }

  Widget titlewidget(String name) {
    return Row(
      spacing: 10.w,
      children: [
        Icon(Icons.tag, size: 18.sp, color: Colors.grey),
        Text(
          name,
          style: TextStyle(
            color: Colors.grey,
            fontFamily: AppFonts.ggsans,
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }
}
