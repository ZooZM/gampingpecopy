import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';

class CustomBottomNavBar extends StatelessWidget {

  CustomBottomNavBar({
    super.key,

    required this.onTap,
    required this.currentIndex,
    required this.bottomNavBarData,
  });

  void Function(int)? onTap;
  final int currentIndex;
  final List bottomNavBarData;

  @override
  Widget build(BuildContext context) {

    return AnimatedBottomNavigationBar.builder(
      itemCount: bottomNavBarData.length,
      tabBuilder: (int index, bool isActive) {
        final color = isActive
            ? Theme.of(context).primaryColor
            :  Colors.grey;
        return Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              isActive
                  ? bottomNavBarData[index]['active']
                  : bottomNavBarData[index]['icon'],
              height: 25.h,
              color: isActive ? Theme.of(context).primaryColor : null,
            ),
            SizedBox(height: 4.h),
            Text(
              bottomNavBarData[index]['label'],
              style: TextStyle(
                color: color,
                fontSize: 12.sp,
              ),
            ),
          ],
        );
      },
      backgroundColor: Colors.white,
      activeIndex: currentIndex,
      gapLocation: GapLocation.none,
      notchSmoothness: NotchSmoothness.softEdge,
      onTap: onTap!,
    );
  }
// }
//
// }
}
