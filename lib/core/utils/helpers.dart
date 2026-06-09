import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class Helpers {
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy', 'id_ID').format(date);
  }

  static String formatDateTime(DateTime date) {
    return DateFormat('dd MMM yyyy, HH:mm', 'id_ID').format(date);
  }

  static String formatTime(DateTime date) {
    return DateFormat('HH:mm', 'id_ID').format(date);
  }

  static String generateNomorKasus() {
    final now = DateTime.now();
    final random = now.millisecondsSinceEpoch % 10000;
    return 'POL/${now.year}/${now.month.toString().padLeft(2, '0')}/${random.toString().padLeft(4, '0')}';
  }

  static String statusLabel(String status) {
    switch (status.toLowerCase()) {
      case 'menunggu':
        return 'Menunggu';
      case 'diproses':
        return 'Diproses';
      case 'selesai':
        return 'Selesai';
      case 'ditolak':
        return 'Ditolak';
      case 'baru':
        return 'Baru';
      case 'investigasi':
        return 'Investigasi';
      case 'penangkapan':
        return 'Penangkapan';
      case 'sidang':
        return 'Sidang';
      case 'aktif':
        return 'Aktif';
      case 'cuti':
        return 'Cuti';
      case 'tugas_luar':
        return 'Tugas Luar';
      default:
        return status;
    }
  }

  static Widget statusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.statusColor(status).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.statusColor(status).withValues(alpha: 0.3),
        ),
      ),
      child: Text(
        statusLabel(status),
        style: TextStyle(
          color: AppColors.statusColor(status),
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  static void showSnackBar(BuildContext context, String message,
      {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? AppColors.error : AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  static void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      ),
    );
  }
}
