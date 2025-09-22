import 'dart:developer';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/data/models/channel/channel.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';
import 'package:mob_disocrd/data/service/service.dart';
import 'package:uuid/uuid.dart';

class FinalizeServerScreen extends ConsumerWidget {
  const FinalizeServerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TextEditingController serverNameController = TextEditingController();
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    final ValueNotifier<bool> isLoading = ValueNotifier(false);
    final ValueNotifier<bool> isButtonEnabled = ValueNotifier(false);

    void onCreateServer(BuildContext context) async {
      if (!_formKey.currentState!.validate()) {
        return;
      }
      isLoading.value = true;
      try {
        await Services.channel.createChannel(
          position: -1,
          name: serverNameController.text.trim(),
          uniqueId: Uuid().v4(),
        );
        context.go(AppRoute.tabbar);
      } catch (e) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to create server: $e')));
      } finally {
        isLoading.value = false;
      }
    }

    serverNameController.addListener(() {
      isButtonEnabled.value = serverNameController.text.trim().isNotEmpty;
    });

    return Scaffold(
      backgroundColor: const Color(0xFF0F1012),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 12.h),
              Center(
                child: Text(
                  'Create Your Server',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 6.h),
              Center(
                child: Text(
                  'Your server is where you and your friends hang out. Make yours and start talking.',
                  style: TextStyle(color: Colors.grey[400], fontSize: 12.sp),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 12.h),
              Center(
                child: GestureDetector(
                  onTap: () {},
                  child: SizedBox(
                    width: 70.w,
                    height: 70.w,
                    child: DottedBorder(
                      color: Colors.grey[600]!,
                      strokeWidth: 2,
                      dashPattern: const [6, 6],
                      borderType: BorderType.RRect,
                      radius: Radius.circular(35.r),
                      child: Center(
                        child: Icon(
                          Icons.camera_alt_outlined,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'SERVER NAME',
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 6.h),
              // Input box with validation and clear button
              SizedBox(
                height: 48.h,
                child: TextFormField(
                  controller: serverNameController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 14.h,
                    ),
                    filled: true,
                    fillColor: const Color(0xFF1E1F22),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6.r),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: serverNameController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, color: Colors.grey),
                            onPressed: () {
                              serverNameController.clear();
                            },
                          )
                        : null,
                    hintText: 'Enter server name',
                    hintStyle: TextStyle(
                      color: Colors.grey[500],
                      fontSize: 12.sp,
                    ),
                  ),
                  cursorColor: Colors.white,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Server name is required';
                    }
                    if (value.trim().length < 3) {
                      return 'Server name must be at least 3 characters';
                    }
                    if (value.trim().length > 32) {
                      return 'Server name must be less than 32 characters';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    isButtonEnabled.value = value.trim().isNotEmpty;
                  },
                ),
              ),
              SizedBox(height: 6.h),
              RichText(
                text: TextSpan(
                  style: TextStyle(color: Colors.grey[600], fontSize: 10.sp),
                  children: [
                    const TextSpan(
                      text: 'By creating a server, you agree to Discord\'s ',
                    ),
                    TextSpan(
                      text: 'Community Guidelines.',
                      style: const TextStyle(color: Colors.blue),
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                  ],
                ),
              ),
              SizedBox(height: 18.h),
              ValueListenableBuilder<bool>(
                valueListenable: isLoading,
                builder: (context, loading, _) {
                  return ValueListenableBuilder<bool>(
                    valueListenable: isButtonEnabled,
                    builder: (context, enabled, __) {
                      return SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: loading || !enabled
                              ? null
                              : () => onCreateServer(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF5865F2),
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                          ),
                          child: loading
                              ? SizedBox(
                                  height: 18.h,
                                  width: 18.h,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  'Create Server',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      );
                    },
                  );
                },
              ),
              SizedBox(height: 12.h),
            ],
          ),
        ),
      ),
    );
  }
}

// A custom painter for the dotted border, as the package might not be available.
class DottedBorder extends StatelessWidget {
  final Color color;
  final double strokeWidth;
  final List<double> dashPattern;
  final BorderType borderType;
  final Radius radius;
  final Widget child;

  const DottedBorder({
    super.key,
    required this.child,
    this.color = Colors.black,
    this.strokeWidth = 1,
    this.dashPattern = const <double>[3, 1],
    this.borderType = BorderType.Rect,
    this.radius = const Radius.circular(0),
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DottedPainter(
        color: color,
        strokeWidth: strokeWidth,
        dashPattern: dashPattern,
        borderType: borderType,
        radius: radius,
      ),
      child: child,
    );
  }
}

class _DottedPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final List<double> dashPattern;
  final BorderType borderType;
  final Radius radius;

  _DottedPainter({
    this.color = Colors.black,
    this.strokeWidth = 1,
    this.dashPattern = const <double>[3, 1],
    this.borderType = BorderType.Rect,
    this.radius = const Radius.circular(0),
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    Path path;
    if (borderType == BorderType.RRect) {
      path = _getRRectPath(size, radius);
    } else if (borderType == BorderType.Rect) {
      path = _getRectPath(size);
    } else {
      path = _getCirclePath(size);
    }

    final Path dashPath = Path();
    double distance = 0.0;
    bool draw = true;
    for (final metric in path.computeMetrics()) {
      while (distance < metric.length) {
        final double len = dashPattern[draw ? 0 : 1];
        dashPath.addPath(
          metric.extractPath(distance, distance + len),
          Offset.zero,
        );
        distance += len;
        draw = !draw;
      }
    }
    canvas.drawPath(dashPath, paint);
  }

  Path _getCirclePath(Size size) {
    final double radius = size.width / 2;
    return Path()..addOval(
      Rect.fromCircle(center: Offset(radius, radius), radius: radius),
    );
  }

  Path _getRRectPath(Size size, Radius radius) {
    return Path()..addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        radius,
      ),
    );
  }

  Path _getRectPath(Size size) {
    return Path()..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}

enum BorderType { Rect, RRect, Circle }
