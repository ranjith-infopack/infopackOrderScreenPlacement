import 'package:flutter/material.dart';
import 'package:workdone/values/app_colors.dart';

class Loader extends StatelessWidget {
  final Color? color;
  final double size;
  final double stroke;

  const Loader({this.color, this.size = 24.0, this.stroke = 2.0, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      child: Center(
        child: SizedBox(
          height: size,
          width: size,
          child: CircularProgressIndicator(
            strokeWidth: stroke,
            valueColor: AlwaysStoppedAnimation<Color>(
              color ?? AppColors.primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
