import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/featurs/accounts/presentation/manager/accounts_cubit/accounts_cubit.dart';

import '../../../../core/util/app_consts.dart';
import '../../../../core/util/app_strings.dart';
import '../../../../injection_contanier.dart';
import '../../../../route/paths.dart';
import '../../data/model/options_list_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileListOfOptions extends StatelessWidget {
  final List<OptionsListModel> listModel;
  final void Function()? onTap;

  const ProfileListOfOptions({
    super.key,
    required this.listModel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.0.sp),
      child: Column(
        children: [
          ...List.generate(listModel.length, (index) {
            return GestureDetector(
              onTap: () async {
                if (index == listModel.length - 1) {
                  logout(context);
                } else if (index == listModel.length - 3) {
                  Navigator.pushNamed(context, AppPaths.agentsListScreen);
                } else if (index == listModel.length - 2) {
                  Navigator.pushNamed(
                    context,
                    AppPaths.complaintListScreen,
                    // AppPaths.complaintScreen,
                  );
                } else {
                  Navigator.pop(context);
                }
              },

              child: Container(
                padding: EdgeInsets.all(12.sp),
                margin: EdgeInsets.only(bottom: 10.sp),
                decoration: K.profileCardsBoxDecoration,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 40.w,
                      height: 40.h,
                      padding: EdgeInsets.all(5.sp),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10.r)),
                        color: listModel[index].color,
                      ),
                      child: Icon(
                        listModel[index].icon,
                        size: 20.sp,
                        color: Colors.white,
                      ),
                    ),
                    K.sizedBoxW20,
                    Text(
                      listModel[index].text,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      listModel[index].amount ?? '',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

void logout(BuildContext context) async {
  // Clear Dio Interceptors
  sl<Dio>().interceptors.clear();

  // Clear SharedPreferences
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.clear();

  print('The token is removed: ${prefs.getString(AppStrings.tokenKey)}');

  // Close all Cubits and reset state
  sl<AccountsCubit>().reset();

  init();
  Navigator.pushNamedAndRemoveUntil(context, AppPaths.splash, (route) => false);
}
