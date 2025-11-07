import 'package:flutter/material.dart';

class YouBackgroundPicWidget extends StatelessWidget {
  final String backgroundPicUrl;
  final double height;
  final double width;
  final BoxFit fit;
  final Alignment alignment;
  final Color color;
  final Widget child;

  const YouBackgroundPicWidget({
    super.key,
    this.backgroundPicUrl = '',
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    required this.color,
    this.child = const SizedBox.shrink(),
    this.height = 200,
    this.width = 200,
  });

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;

    return Stack(
      children: [
        Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: color,
            image: backgroundPicUrl.isNotEmpty
                ? DecorationImage(
                    image: NetworkImage(backgroundPicUrl),
                    fit: fit,
                    alignment: alignment,
                  )
                : null,
          ),
          child: child,
        ),

        // 🔹 Top gradient overlay (same height as status bar)
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: statusBarHeight + 10, // thoda aur natural shading
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(1),
                  Colors.black.withOpacity(0.5),
                  Colors.transparent,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
