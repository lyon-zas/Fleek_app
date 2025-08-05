import 'package:fleek/app/core/contants/utils/app_padding.dart';
import 'package:fleek/app/core/contants/utils/dimensioning.dart';
import 'package:fleek/config/theme/theme_extensions.dart';
import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const AppButton._internal({
    required this.isPrimary,
    required this.isEnabled,
    required this.onTap,
    required this.textColor,
    required this.disabledColor,
    required this.color,
    required this.buildContext,
    required this.width,
    required this.height,
    super.key,
    this.label,
    this.style,
    this.borderRadius = 12.0,
    this.borderSide,
    this.isLoading,
  });

  factory AppButton.primaryBtn({
    required String label,
    required VoidCallback onTap,
    required BuildContext context,
    Key? key,
    bool isEnabled = true,
    Color? textColor,
    Color? disabledColor,
    Color? color,
    double? width,
    double? height,
    TextStyle? style,
    double borderRadius = 12.0,
    BorderSide? borderSide,
    bool? isLoading,
  }) {
    return AppButton._internal(
      key: key,
      label: label,
      isPrimary: true,
      isEnabled: isEnabled,
      onTap: onTap,
      textColor: textColor ?? context.colorScheme.onSurface,
      disabledColor: disabledColor ?? context.colorScheme.outline,
      color: color ?? context.colorScheme.onSurface.withValues(alpha: 0.16),
      buildContext: context,
      width: width ?? double.infinity,
      height: height ?? eqH(48),
      style: style,
      borderRadius: borderRadius,
      borderSide: borderSide,
      isLoading: isLoading,
    );
  }
  final String? label;
  final bool isPrimary;
  final bool isEnabled;
  final VoidCallback onTap;
  final Color textColor;
  final Color disabledColor;
  final Color color;
  final double width;
  final double height;
  final TextStyle? style;
  final BuildContext buildContext;
  final double borderRadius;
  final BorderSide? borderSide;
  final bool? isLoading;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: borderSide ?? BorderSide.none,
          ),
          backgroundColor: isEnabled
              ? color
              : context.colorScheme.onSurface.withValues(alpha: 0.16),
          elevation: 1,
          padding: EdgeInsets.zero,
        ),
        onPressed: isEnabled && !(isLoading ?? false) ? onTap : null,
        child: (isLoading ?? false)
            ? Padding(
                padding: pad(horiz: 25),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    backgroundColor: context.colorScheme.primary,
                  ),
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (label != null) ...[
                    Flexible(
                      child: Text(
                        label!,
                        style: style ?? context.textTheme.bodyLarge,
                        overflow: TextOverflow.ellipsis, // Handle long text
                      ),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
