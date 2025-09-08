import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common/AppColors.dart';
import '../../../injection_contanier.dart';
import '../controller/cubit/on_boarding_controller_cubit.dart';
// import 'package:shorebird/shorebird.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.bg,
        body: BlocBuilder<OnBoardingControllerCubit, SplashState>(
          bloc: sl<OnBoardingControllerCubit>()..loadData(context),
          builder: (context, state) {
            final cubit = OnBoardingControllerCubit.get(context);

            // if (state is GetAppVersionSuccess || state is GetAppVersionFromBESuccess || state is SuccessState) {
            cubit.checkVersion();
            // }

            return Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/images/pngs/logoBlack.png',
                    fit: BoxFit.contain,
                    height: MediaQuery.of(context).size.height / 5,
                    width: 300.w,
                  ),
                  SizedBox(
                    width: MediaQuery.of(context).size.width - 100,
                    child: RotatedBox(
                      quarterTurns: 2,
                      child: LinearProgressIndicator(
                        minHeight: 2,
                        color: Theme.of(context).primaryColor,
                        backgroundColor: Theme.of(
                          context,
                        ).scaffoldBackgroundColor.withOpacity(0.5),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
