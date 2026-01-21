import 'package:flutter/material.dart';
import 'package:timesync/app/constants/colors.dart';

enum NeumorphicStyle { normal, inset, pressed }

class NeumorphicContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final NeumorphicStyle style;
  final double? width;
  final double? height;
  final VoidCallback? onTap;

  const NeumorphicContainer({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius = 16,
    this.style = NeumorphicStyle.normal,
    this.width,
    this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget container = Container(
      width: width,
      height: height,
      padding: padding ?? const EdgeInsets.all(16),
      margin: margin,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: _getBoxShadows(),
      ),
      child: child,
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: container,
      );
    }

    return container;
  }

  List<BoxShadow> _getBoxShadows() {
    switch (style) {
      case NeumorphicStyle.normal:
        return [
          BoxShadow(
            color: AppColors.shadowDark.withOpacity(0.3),
            offset: const Offset(4, 4),
            blurRadius: 8,
          ),
          const BoxShadow(
            color: AppColors.shadowLight,
            offset: Offset(-4, -4),
            blurRadius: 8,
          ),
        ];
      case NeumorphicStyle.inset:
        return [
          BoxShadow(
            color: AppColors.shadowDark.withOpacity(0.2),
            offset: const Offset(-2, -2),
            blurRadius: 4,
            // inset: true,
          ),
          BoxShadow(
            color: AppColors.shadowLight.withOpacity(0.7),
            offset: const Offset(2, 2),
            blurRadius: 4,
            // inset: true,
          ),
        ];
      case NeumorphicStyle.pressed:
        return [
          BoxShadow(
            color: AppColors.shadowDark.withOpacity(0.2),
            offset: const Offset(2, 2),
            blurRadius: 4,
          ),
        ];
    }
  }
}
