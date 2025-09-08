import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/localization/change_language.dart';

import '../../../../../common/AppColors.dart';
import '../../../../../core/util/app_consts.dart';
import '../../../../../core/util/validator.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../../../../helper/nav.dart';
import '../../../../../injection_contanier.dart';
import '../../../../../route/paths.dart';
import '../../../../../widgeta/custom_button.dart';
import '../../../../onboarding/controller/cubit/on_boarding_controller_cubit.dart';
// import '../../../../profile/presentaion/manager/profile_cubit/profile_cubit.dart';
// import '../../../../profile/presentaion/manager/profile_cubit/profile_cubit.dart';
import '../../manager/login_cubit.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isCheckingUpdate = false;

  void _checkForUpdate() async {
    setState(() => isCheckingUpdate = true);

    // Call checkVersion from OnBoardingControllerCubit
    await Future.delayed(const Duration(seconds: 2)); // Simulating delay
    sl<OnBoardingControllerCubit>().checkVersion();

    setState(() => isCheckingUpdate = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: EdgeInsets.all(58.0.sp),
        child: BlocBuilder<LoginCubit, LoginState>(
          builder: (context, state) {
            final cubit = context.read<LoginCubit>();

            return Form(
              key: cubit.formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 80.h),

                    Image.asset(
                      'assets/images/pngs/logoBlack.png',
                      width: 200.w,
                      height: 50.h,
                    ),
                    K.sizedBoxH20,
                    Center(
                      child: Text(
                        'You must sign in to join',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Center(
                      child: Text(
                        'Log in to access your Payz365 wallet \n and enjoy quick, secure payments',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 14.sp,
                          // fontWeight :FontWeight.bold
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    K.sizedBoxH20,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(LocaleKeys.email.tre, style: K.blackCardTextStyle),
                      ],
                    ),

                    K.sizedBoxH10,
                    Row(
                      children: [
                        Text(
                          'Email or Username',
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                            fontSize: 12.sp,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                    K.sizedBoxH10,
                    TextFormField(
                      controller: cubit.phoneController,
                      //suriya@gamingpe.com
                      focusNode: cubit.phoneNode,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp,
                      ),
                      validator: (p0) => TValidator.email(p0, 'Email'),
                      decoration: InputDecoration(
                        hintText: 'Enter Email or Username',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                        labelStyle: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                        prefixIcon: Icon(
                          Icons.person,
                          color: Colors.grey.withOpacity(.4),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: const BorderSide(
                            color: Colors.grey,
                            width: 0.0,
                          ),
                        ),
                      ),
                    ),
                    K.sizedBoxH20,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Password',
                          style: TextStyle(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                            fontSize: 12.sp,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ),
                    K.sizedBoxH10,

                    TextFormField(
                      controller: cubit.passcodeController,
                      focusNode: cubit.passcodeNode,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 12.sp,
                      ),
                      onEditingComplete: () {
                        cubit.validateForm(context);
                      },
                      onFieldSubmitted: (v) => cubit.validateForm(context),
                      validator: (value) =>
                          TValidator.normalValidator(value, hint: 'Password'),
                      obscureText: !cubit.isPasswordVisible,
                      // Link visibility to cubit
                      decoration: InputDecoration(
                        errorStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        hintText: 'Enter password',
                        hintStyle: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                        labelStyle: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                        prefixIcon: Icon(
                          Icons.lock,
                          color: Colors.grey.withOpacity(.4),
                          size: 25.sp,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: const BorderSide(color: Colors.grey),
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            cubit.isPasswordVisible
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            cubit
                                .togglePasswordVisibility(); // Call cubit method
                          },
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.r),
                          borderSide: const BorderSide(
                            color: Colors.grey,
                            width: 0.0,
                          ),
                        ),
                      ),
                    ),

                    K.sizedBoxH20,
                    K.sizedBoxH20,
                    BlocConsumer<LoginCubit, LoginState>(
                      listener: (context, state) {
                        if (state is LoginSuccess) {
                          NavigationHelper.navigateAfterBuild(
                            context,
                            AppPaths.home,
                          );
                        }
                      },
                      builder: (context, state) {
                        return SizedBox(
                          height: 49.h,
                          // width:100.w,
                          child: CustomButton(
                            onPressed: () {
                              cubit.validateForm(context);
                            },
                            bg: AppColors.primaryAppColor,
                            isValid: true,
                            isLoading: (state is LoginLoading) ? true : false,
                            isBorder: true,
                            text: LocaleKeys.login.tre,
                            borderColors: AppColors.primaryAppColor,
                            style: Theme.of(context).textTheme.bodyMedium!
                                .copyWith(
                                  fontWeight: FontWeight.w600,

                                  color: Colors.white,
                                  fontSize: 16.sp,
                                ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      // Floating Action Button (Check Update)
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,

        children: [
          // BlocBuilder<ProfileCubit, ProfileState>(
          //     bloc: context.read<ProfileCubit>()..getThePackageInfo(),
          //     builder: (context, state) {
          //       return Container(
          //         child: Text(
          //         'The version is ${context.read<ProfileCubit>().version} (1)',//appVersionFromApkPackage
          //           style: TextStyle(
          //               color: Colors.grey.shade700, fontSize: 12.sp),
          //         ),
          //       );
          //     }),
          K.sizedBoxW20,

          // BlocBuilder<OnBoardingControllerCubit, SplashState>(
          //     bloc: context.read<OnBoardingControllerCubit>()..getAppVersionFromApkPackage(),
          //     builder: (context, state) {
          //       return Container(
          //         child: Text(
          //           'The version is ${context.read<OnBoardingControllerCubit>().appVersionFromApkPackage} (1)',//appVersionFromApkPackage
          //           style: TextStyle(
          //               color: Colors.grey.shade700, fontSize: 12.sp),
          //         ),
          //       );
          //     }),
          K.sizedBoxW20,
          FloatingActionButton(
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
        ],
      ),
    );
  }
}
