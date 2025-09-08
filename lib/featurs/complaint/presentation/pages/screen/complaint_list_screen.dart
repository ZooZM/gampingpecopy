import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/common/AppColors.dart';
import '../../../../../core/util/app_consts.dart';
import '../../../../../route/paths.dart';
import '../../components/com_list.dart';

class ComplaintListScreen extends StatelessWidget {
  const ComplaintListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Complaints ',
          style: K.blackCardBoldTextStyle,
        ),
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 30.h,
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppPaths.complaintScreen,
                );
              },
              child: DottedBorder(
                // color: Colors.blue,
                // strokeWidth: 1.5,
                // dashPattern: const [6, 3],
                // borderType: BorderType.RRect,
                // radius: Radius.circular(12.r),
                child: Container(
                  padding:
                      EdgeInsets.symmetric(vertical: 12.h, horizontal: 13.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Add New Complaint',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                      const Icon(
                        Icons.add_circle_outline,
                        color: Colors.blue,
                        size: 24.0, // Icon size
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 10.h,
          ),
          const Expanded(child: ComplaintList()),
        ],
        // ),
      ),
    );
  }
}
