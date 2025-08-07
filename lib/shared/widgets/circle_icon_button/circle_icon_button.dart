import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CircleIconButton extends StatelessWidget {
  final String asset;
  final VoidCallback? onTap;
  final Color iconColor;
  final Color circleColor;
  final double iconSize;
  final double circleSize;

  const CircleIconButton({
    required this.asset,
    required this.onTap,
    required this.iconColor,
    required this.circleColor,
    this.iconSize = 24,
    this.circleSize = 36,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(circleSize / 2),
        onTap: onTap,
        child: Container(
          width: circleSize,
          height: circleSize,
          decoration: BoxDecoration(color: circleColor, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: SvgPicture.asset(
            asset,
            color: iconColor,
            width: iconSize,
            height: iconSize,
          ),
        ),
      ),
    );
  }
}
