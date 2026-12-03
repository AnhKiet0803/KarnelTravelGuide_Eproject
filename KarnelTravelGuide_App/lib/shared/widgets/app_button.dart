import 'package:flutter/material.dart';
import '../../app/theme.dart';

enum AppButtonVariant { primary, secondary, accent, outline, danger }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.fullWidth = true,
    this.height = 48,
    this.pill = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;
  final bool isLoading;
  final bool fullWidth;
  final double height;
  final bool pill;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(pill ? 50 : 12);
    final child = isLoading
        ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2.2, color: Colors.white),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
              ),
            ],
          );

    Widget button;
    if (variant == AppButtonVariant.outline) {
      button = OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.border, width: 1.3),
          shape: RoundedRectangleBorder(borderRadius: radius),
          minimumSize: Size(fullWidth ? double.infinity : 0, height),
          padding: const EdgeInsets.symmetric(horizontal: 18),
        ),
        child: child,
      );
    } else {
      Color bg;
      switch (variant) {
        case AppButtonVariant.secondary:
          bg = AppColors.secondary;
        case AppButtonVariant.accent:
          bg = AppColors.accent;
        case AppButtonVariant.danger:
          bg = AppColors.error;
        default:
          bg = AppColors.primary;
      }

      button = ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: Colors.white,
          disabledBackgroundColor: bg.withValues(alpha: 0.55),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: radius),
          minimumSize: Size(fullWidth ? double.infinity : 0, height),
          padding: const EdgeInsets.symmetric(horizontal: 18),
        ),
        child: child,
      );
    }

    return button;
  }
}
