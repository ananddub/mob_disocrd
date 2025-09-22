import 'package:amicons/amicons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/core/color_theme.dart';

class CreateServerScreen extends StatelessWidget {
  const CreateServerScreen({Key? key}) : super(key: key);
  void onClickCreateMyown(BuildContext context) {
    context.push(AppRoute.createMyOwn);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DiscordTheme.backgroundDarker,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          alignment: Alignment.topRight,
          icon: Icon(Icons.close, color: Colors.white, size: 18.sp),
          onPressed: () => Navigator.of(context).pop(),
          iconSize: 28.sp,
          padding: EdgeInsets.zero,
          constraints: BoxConstraints(),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Create Your Server',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Text(
                    'Your server is where you and your friends hang out. Make yours and start talking.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[400], fontSize: 11.sp),
                  ),
                  SizedBox(height: 12.h),
                  GestureDetector(
                    onTap: () => onClickCreateMyown(context),
                    child: _buildTemplateCard(
                      icon: Icons.add_circle_outline,
                      title: 'Create My Own',
                      iconColor: Colors.green,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Start from a template',
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 10.sp,
                      ),
                    ),
                  ),
                  SizedBox(height: 5.h),
                  _buildTemplateCard(
                    icon: Amicons.lucide_gamepad2,
                    title: 'Gaming',
                  ),
                  SizedBox(height: 5.h),
                  _buildTemplateCard(
                    icon: Icons.school_outlined,
                    title: 'School Club',
                  ),
                  SizedBox(height: 5.h),
                  _buildTemplateCard(
                    icon: Icons.book_outlined,
                    title: 'Study Group',
                  ),
                  SizedBox(height: 5.h),
                  _buildTemplateCard(
                    icon: Icons.favorite_border,
                    title: 'Friends',
                  ),
                  SizedBox(height: 5.h),
                  _buildTemplateCard(
                    icon: Icons.palette_outlined,
                    title: 'Artists & Creators',
                  ),
                  SizedBox(height: 5.h),
                  _buildTemplateCard(
                    icon: Icons.people_alt_outlined,
                    title: 'Local Community',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        margin: EdgeInsets.only(bottom: 20.h),
        padding: EdgeInsets.all(12.0.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Already have an invite?',
              style: TextStyle(color: Colors.grey[400], fontSize: 11.sp),
            ),
            SizedBox(height: 5.h),
            SizedBox(
              height: 32.h,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5865F2),
                  minimumSize: Size(double.infinity, 32.h),
                  padding: EdgeInsets.symmetric(vertical: 0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                ),
                child: Text(
                  'Join a Server',
                  style: TextStyle(color: Colors.white, fontSize: 12.sp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTemplateCard({
    required IconData icon,
    required String title,
    Color? iconColor,
  }) {
    return Card(
      color: const Color(0xFF2F3136),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: EdgeInsets.symmetric(vertical: 4.h, horizontal: 0),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 7.h, horizontal: 12.w),
        child: Row(
          children: [
            Icon(icon, color: iconColor ?? Colors.white, size: 26.sp),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16.sp),
          ],
        ),
      ),
    );
  }
}
