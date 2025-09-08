



import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

class SmsService {
  static const MethodChannel _channel = MethodChannel("com.example.yourapp/sms");

  final TextEditingController otpController;

  SmsService(this.otpController);

  void startListeningForSms() {
    _channel.setMethodCallHandler((call) async {
      if (call.method == "onOtpReceived") {
        String otp = call.arguments;
        print("OTP Received: $otp");
        otpController.text = otp;
      }
    });

    _channel.invokeMethod("startSmsListener");
  }
}
