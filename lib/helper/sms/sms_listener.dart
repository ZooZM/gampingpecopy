import 'package:flutter/services.dart';

class SmsListener {
  static const platform = MethodChannel('com.example.smsreader/sms');

  static void startListening(
    Function(String sender, String message, String id, String receiveDate)
    onSmsReceived,
  ) {
    platform.setMethodCallHandler((MethodCall call) async {
      if (call.method == 'onSmsReceived') {
        final String sender = call.arguments['sender'] ?? 'Unknown';
        final String message = call.arguments['message'] ?? '';
        final String id = call.arguments['id'] ?? '';

        String receiveDate = call.arguments['receiveDate'];

        print("Received SMS from $sender: $message");

        onSmsReceived(sender, message, id, receiveDate);
      }
    });
  }
}
