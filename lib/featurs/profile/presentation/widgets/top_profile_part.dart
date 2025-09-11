import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/featurs/home/presentation/manager/home_cubit.dart';
import 'package:gamingpe/featurs/profile/presentation/widgets/user_avatar.dart';

import '../../../../common/AppColors.dart';
import '../../../../core/util/app_consts.dart';
import '../../../../widgeta/custom_button.dart';
import '../manager/profile_cubit/profile_cubit.dart';

class TopProfilePart extends StatelessWidget {
  const TopProfilePart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primaryColorDark,
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.all(15.sp),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          K.sizedBoxH20,
          Row(
            children: [
              const UserAvatar(),
              K.sizedBoxW20,
              // BlocBuilder(builder: (){
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  final cubit = context.read<ProfileCubit>();
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cubit.username,
                        style: TextStyle(color: Colors.white, fontSize: 22.sp),
                      ),
                      // Text('87967982972',style: TextStyle(color: Colors.grey, fontSize: 18.sp),),
                    ],
                  );
                },
              ),
            ],
          ),
          K.sizedBoxH20,

          BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              return Row(
                children: [
                  if (!state.isAgent) // Render only if isAgent is true
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        child: CustomButton(
                          onPressed: () {
                            // showCustomBottomSheet(context, onPressed: () {});
                          },
                          bg: Colors.white,
                          isValid: true,
                          isBorder: true,
                          text: 'Create Agent',
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.primaryColorDark,
                                fontSize: 13.sp,
                              ),
                        ),
                      ),
                    ),
                  K.sizedBoxW10,
                ],
              );
            },
          ),
          K.sizedBoxH20,
        ],
      ),
    );
  }
}
