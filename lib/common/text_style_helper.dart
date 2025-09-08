import 'package:flutter/material.dart';

class TextStyleHelper {
  static bool isDifferentStyle(String line) {
    return line.startsWith('UTR:') ||
        line.startsWith('Order ID:') ||
        line.startsWith('Status:') ||
        line.startsWith('Amount:') ||
        line.startsWith('Transaction Status:');
  }

  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'processing':
        return const Color(0xFF6B53AC); // Dark Purple
      case 'success':
        return const Color(0xFF00A05E); // Green
      case 'failed':
        return const Color(0xFFE5003E); // Red
      case 'page_viewed':
        return const Color(0xFFFF8200); // Orange
      default:
        return Colors.black;
    }
  }
}
