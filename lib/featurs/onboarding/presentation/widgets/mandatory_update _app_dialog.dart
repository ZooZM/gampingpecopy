


import 'package:flutter/material.dart';

void showMandatoryUpdateDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false, // Prevent dismissing by tapping outside
    builder: (context) {
      return WillPopScope(
        onWillPop: () async => false, // Disable back navigation
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Text(
            "Update Required",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: const Text(
            "A new version of the app is available. Please update to continue using the app.",
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                // TODO: Add your update logic here (e.g., navigate to the Play Store or update URL)
                print("Navigate to update page");
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Button color
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text("Update"),
            ),
          ],
        ),
      );
    },
  );
}

