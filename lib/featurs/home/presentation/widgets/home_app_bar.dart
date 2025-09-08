import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/core/util/app_consts.dart';
import 'package:gamingpe/data.dart';
import 'package:gamingpe/featurs/home/presentation/manager/home_cubit.dart';
import 'package:gamingpe/featurs/profile/presentation/pages/profile_screen.dart';

PreferredSizeWidget homeAppBar(BuildContext context) {
  return AppBar(
    automaticallyImplyLeading: false,
    backgroundColor: Colors.white,
    title: context.read<HomeCubit>().state.currentIndex == 0
        ? Image.asset('assets/images/pngs/logoBlack.png', width: 150.w)
        : Text(
            bottomNavBarData
                .elementAt(
                  context.read<HomeCubit>().state.currentIndex,
                )['label']
                .toString()
                .toUpperCase(),
            style: K.blackCardBoldTextStyle,
          ),
    centerTitle: false,
    actions: [
      context.read<HomeCubit>().state.currentIndex == 0
          ? InkWell(
              onTap: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //       builder: (context) => ProfileScreen()),
                // );
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  Navigator.of(context).push(_createRoute());
                });
              },

              child: Icon(
                Icons.account_circle,
                size: 35.sp,
                color: Colors.black,
              ),
            )
          : const SizedBox(),
      K.sizedBoxW10,
    ],
  );
}

Route _createRoute() {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) =>
        const ProfileScreen(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      final tween = Tween(begin: begin, end: end);
      final offsetAnimation = animation.drive(tween);
      return SlideTransition(position: offsetAnimation, child: child);
    },
  );
}
