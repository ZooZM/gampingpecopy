import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/common/AppColors.dart';
import 'package:gamingpe/core/util/app_consts.dart';
import 'package:gamingpe/data.dart';
import 'package:gamingpe/featurs/home/presentation/manager/home_cubit.dart';
import 'package:gamingpe/featurs/onboarding/controller/cubit/on_boarding_controller_cubit.dart';
import 'package:gamingpe/featurs/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:gamingpe/featurs/profile/presentation/widgets/profile_options_list.dart';
import 'package:gamingpe/featurs/profile/presentation/widgets/top_profile_part.dart';
import 'package:gamingpe/injection_contanier.dart';

class ProfileBody extends StatefulWidget {
  const ProfileBody({super.key});

  @override
  State<ProfileBody> createState() => _ProfileBodyState();
}

class _ProfileBodyState extends State<ProfileBody> {
  bool isCheckingUpdate = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      _checkForUpdate();
    });
  }

  Future<void> _checkForUpdate() async {
    if (isCheckingUpdate) return;

    setState(() => isCheckingUpdate = true);

    try {
      await sl<OnBoardingControllerCubit>().checkVersion();
    } catch (e) {
      debugPrint("Error while checking update: $e");
    } finally {
      if (mounted) setState(() => isCheckingUpdate = false);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit(sl(), sl()),
      child: Scaffold(
        backgroundColor: AppColors.bg,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Text('Profile', style: K.blackCardBoldTextStyle),
          centerTitle: false,
          leading: null,
        ),
        body: SafeArea(
          //version
          child: BlocBuilder<HomeCubit, HomeState>(
            bloc: sl<HomeCubit>()..getIsAgent(),
            builder: (context, state) {
              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const TopProfilePart(),
                          K.sizedBoxH20,
                          ProfileListOfOptions(
                            listModel: listOfOptions
                                .where(
                                  (item) => listOfOptions.indexOf(item) != 1,
                                )
                                .toList(),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  BlocBuilder<ProfileCubit, ProfileState>(
                    bloc: context.read<ProfileCubit>()..getThePackageInfo(),
                    builder: (context, state) {
                      return SizedBox(
                        child: Text(
                          'The version is ${context.read<ProfileCubit>().version} (2), Date: ${context.read<ProfileCubit>().dateOfCreation} .',
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 12.sp,
                          ),
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 30.h),
                ],
              );
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: isCheckingUpdate ? null : _checkForUpdate,
          backgroundColor: isCheckingUpdate ? Colors.grey : Colors.blue,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return ScaleTransition(scale: animation, child: child);
            },
            child: isCheckingUpdate
                ? const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    key: ValueKey("loader"),
                  )
                : const Icon(Icons.system_update, key: ValueKey("icon")),
          ),
        ),
      ),
    );
  }
}
