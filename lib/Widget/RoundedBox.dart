import 'package:flutter/material.dart';
import '../Constrant/AppTheme/color_style.dart';

class RoundedBox extends StatelessWidget {
  final int width;
  final int height;
  final double borderRadius;
  final IconData iconData;
  final Color borderColor;
  final Color icon_color;

  const RoundedBox({
    super.key,
    this.width = 38,
    this.height = 38,
    this.borderRadius = 30.0,
    required this.borderColor,
    required this.icon_color,
    required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: light_gray, // Border color
          width: 1, // Border width
        ),
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Container(
        width: width.toDouble(),
        height: height.toDouble(),
        child: Icon(iconData,size: 24, color: icon_color,)
      ),
    );
  }
}
