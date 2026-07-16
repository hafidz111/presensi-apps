import 'package:flutter/material.dart';
import 'package:mobile_layout/style/app_colors.dart';

enum AppSnackBarType { success, error, warning, info }

class AppSnackBar {
  static void show(
    BuildContext context,
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
  }) {
    final config = _configFor(type);

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(config.icon, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(message, style: const TextStyle(color: Colors.white)),
            ),
          ],
        ),
        backgroundColor: config.color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static void success(BuildContext context, String message) {
    show(context, message, type: AppSnackBarType.success);
  }

  static void error(BuildContext context, String message) {
    show(context, message, type: AppSnackBarType.error);
  }

  static void warning(BuildContext context, String message) {
    show(context, message, type: AppSnackBarType.warning);
  }

  static void info(BuildContext context, String message) {
    show(context, message, type: AppSnackBarType.info);
  }

  static ({Color color, IconData icon}) _configFor(AppSnackBarType type) {
    switch (type) {
      case AppSnackBarType.success:
        return (color: AppColors.success, icon: Icons.check_circle_outline);
      case AppSnackBarType.error:
        return (color: AppColors.error, icon: Icons.error_outline);
      case AppSnackBarType.warning:
        return (color: AppColors.warning, icon: Icons.warning_amber_rounded);
      case AppSnackBarType.info:
        return (color: AppColors.info, icon: Icons.info_outline);
    }
  }
}
