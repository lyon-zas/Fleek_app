import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:flutter/material.dart';

class TimerActionButton extends StatelessWidget {
  const TimerActionButton({
    required this.icon,
    required this.onTap,
    this.backgroundColor,
    this.iconColor,
    super.key,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color? backgroundColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color:
              backgroundColor ??
              context.colorScheme.surface.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(64),
        ),
        child: Icon(
          icon,
          color: iconColor ?? context.colorScheme.onSurface,
          size: 24,
        ),
      ),
    );
  }
}
