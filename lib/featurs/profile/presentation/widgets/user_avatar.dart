import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/common/AppColors.dart';

class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 33.0.r,
      backgroundColor: Colors.white,
      child: CircleAvatar(
        radius: 30.0.r,
        backgroundColor: AppColors.primaryColorDark,
        child: Icon(Icons.person, size: 40.0.sp, color: Colors.white),
      ),
    );
  }
}
