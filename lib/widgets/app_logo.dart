import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.fontSize = 28});

  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      const TextSpan(
        text: 'Lil',
        children: [
          TextSpan(
            text: 'gym',
            style: TextStyle(color: AppColors.crimson),
          ),
        ],
      ),
      style: TextStyle(fontFamily: 'Marola', fontSize: fontSize),
    );
  }
}
