import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF5F33E1);
  static const Color primaryDark = Color(0xFF3D1FA8);
  static const Color primaryLight = Color(0xFF8B6CF0);
  static const Color accent = Color(0xFF7C4DFF);

  static const Color success = Color(0xFF16A34A);
  static const Color error = Color(0xFFDC2626);
  static const Color warning = Color(0xFFD97706);
  static const Color info = Color(0xFF2563EB);

  static const Color background = Colors.white;
  static const Color surface = Colors.white;
  static const Color glass = Color(0xCCFFFFFF);

  static const Color gray100 = Color(0xFFF3F4F6);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray300 = Color(0xFFD1D5DB);
  static const Color gray400 = Color(0xFF9CA3AF);
  static const Color gray500 = Color(0xFF6B7280);
  static const Color gray600 = Color(0xFF4B5563);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray800 = Color(0xFF1F2937);
  static const Color gray900 = Color(0xFF111827);

  static const Color textHighEmphasis = gray900;
  static const Color textMediumEmphasis = gray700;
  static const Color textLowEmphasis = gray500;
  static const Color textOnGradient = Colors.white;

  static const LinearGradient authGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryLight, primary, primaryDark],
  );
}
