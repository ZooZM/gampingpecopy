import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/featurs/auth/presentation/pages/login/login_screen.dart';
// import 'package:gamingpe/featurs/homeScreen/presentaion/pages/home_screen.dart';
import 'package:introduction_slider/source/presentation/pages/introduction_slider.dart';
import 'package:introduction_slider/source/presentation/widgets/background_decoration.dart';
import 'package:introduction_slider/source/presentation/widgets/buttons.dart';
import 'package:introduction_slider/source/presentation/widgets/dot_indicator.dart';
import 'package:introduction_slider/source/presentation/widgets/introduction_slider_item.dart';

import '../../../generated/assets.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          IntroductionSlider(
            items: [
              onBoardingSinglPage(
                title: "Fast \nSecure \nReliable",
                subTitle:
                    "Experience seamless transactions tailored for the gaming world.",
                image: Assets.pngsOnboarding2,
              ),
              onBoardingSinglPage(
                title: "Swift \nSecure \nConsistent",
                subTitle:
                    "Unlock smooth, secure transactions designed to elevate journey.",
                image: Assets.pngsOnboarding3,
              ),
              onBoardingSinglPage(
                title: "Global \nEffortless \nInnovative",
                subTitle:
                    "Unlock next-level payment solutions toenhance your gaming.",
                image: Assets.pngsOnboarding1,
              ),
            ],
            dotIndicator: const DotIndicator(),
            done: Done(
              child: Container(
                padding: EdgeInsets.all(12.sp),
                margin: EdgeInsets.all(2.sp),
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                child: const Text(
                  'Get Started  ',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              home: const LoginScreen(),
              // home: HomeScreen(),
            ),
            next: Next(
              child: Container(
                width: 80.w,
                height: 40.h,
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.all(Radius.circular(5)),
                ),
                child: const Icon(Icons.arrow_forward, color: Colors.white),
              ),
            ),
          ),
          Positioned(
            top: 80.h,
            child: Image.asset(
              'assets/images/pngs/logo.png',
              width: 300.w,
              height: 60.h,
            ),
          ),
        ],
      ),
    );
  }

  IntroductionSliderItem onBoardingSinglPage({
    required String title,
    required String subTitle,
    required String image,
  }) {
    return IntroductionSliderItem(
      title: SizedBox(
        width: 355.w,
        child: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 55.sp,
          ),
        ),
      ),
      subtitle: SizedBox(
        width: 366.w,
        child: Text(
          subTitle,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 30.sp,
          ),
          textAlign: TextAlign.start,
        ),
      ),
      backgroundImageDecoration: BackgroundImageDecoration(
        image: AssetImage(image),
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.6),
          BlendMode.darken,
        ),
        fit: BoxFit.cover,
        opacity: 1.0,
      ),
    );
  }
}
