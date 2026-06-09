import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF003087);
  static const Color primaryLight = Color(0xFF0050C8);
  static const Color secondary = Color(0xFFFFD700);
  static const Color accent = Color(0xFFE53935);
  static const Color background = Color(0xFFF0F4F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFF9CA3AF);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color divider = Color(0xFFE5E7EB);
  static const Color inputBorder = Color(0xFFD1D5DB);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF003087), Color(0xFF0050C8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFE53935), Color(0xFFEF5350)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static Color statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'menunggu':
      case 'baru':
        return warning;
      case 'diproses':
      case 'investigasi':
        return primaryLight;
      case 'selesai':
        return success;
      case 'ditolak':
        return error;
      default:
        return textSecondary;
    }
  }
}
