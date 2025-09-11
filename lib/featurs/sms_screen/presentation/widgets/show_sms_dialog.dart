import 'package:dartz/dartz.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../helper/sms/sms_services.dart';
import '../../../../injection_contanier.dart';

void showSmsDetails(BuildContext context, Map<String, dynamic> message) {
  bool showDeviceInfo = false;

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            backgroundColor: Colors.white,
            title: const Text(
              "Message Details",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Message Content:",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  SelectableText(
                    message["messageContent"] ?? "No content",
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Received Date:",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    message["receivedDate"] ?? "Unknown date",
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const SizedBox(height: 10),

                  // Display Device Info Button
                  TextButton(
                    onPressed: () {
                      setState(() {
                        showDeviceInfo = !showDeviceInfo;
                      });
                    },
                    child: Text(
                      showDeviceInfo
                          ? "Hide Device Info"
                          : "Display Device Info",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ),

                  // Device Info Section (Hidden initially)
                  if (showDeviceInfo) ...[
                    const Divider(),
                    const Text(
                      "Device Info:",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Device Model: ${message["deviceModel"] ?? "Unknown"}",
                      style: const TextStyle(fontSize: 14),
                    ),
                    Text(
                      "Manufacturer: ${message["manufacturer"] ?? "Unknown"}",
                      style: const TextStyle(fontSize: 14),
                    ),
                    Text(
                      "Android Version: ${message["androidVersion"] ?? "Unknown"}",
                      style: const TextStyle(fontSize: 14),
                    ),
                    Text(
                      "App Version: ${message["appVersion"] ?? "Unknown"}",
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Close"),
              ),
              TextButton(
                onPressed: () async {
                  print(
                    ' id :  ${message["messageId"]} , messageContent : ${message["messageContent"]} , receivedDate : ${message["receivedDate"]}',
                  );
                  try {
                    await sl<SendSmsService>()
                        .sendMessageToServer(
                          messageContent: message["messageContent"] ?? '',
                          messageId: message["messageId"] ?? '',
                          receivedDate: message["receivedDate"] ?? '',
                        )
                        .then((v) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Message sent successfully!"),
                            ),
                          );
                        });
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Failed to send message: $e")),
                    );
                    throw Exception("Failed to send message: $e");
                  }
                  Navigator.pop(context);
                },
                child: const Text("Send To Server"),
              ),
            ],
          );
        },
      );
    },
  );
}
