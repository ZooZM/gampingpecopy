
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/featurs/sms_screen/presentation/widgets/show_sms_dialog.dart';

class SmsTile extends StatelessWidget {
  final Map<String, dynamic> sms;
  final int index;

  const SmsTile({super.key, required this.sms, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.sp),
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        color: const Color(0xFFFAFAFA),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ListTile(
          minLeadingWidth: 20,
          title: Text(
            sms["messageContent"] ?? "No Content",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            "Sender: ${sms["address"] ?? "Unknown"}\n"
                "Received: ${sms["receivedDate"] ?? "Unknown"}",
            style: const TextStyle(fontSize: 12, color: Colors.black),
          ),
          onTap: () => showSmsDetails(context, sms , ),
        ),
      ),
    );
  }
}
