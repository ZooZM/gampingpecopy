import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/common/AppColors.dart';
import 'package:gamingpe/featurs/home/presentation/widgets/home_app_bar.dart';
// import 'package:gamingpe/featurs/profile/presentaion/pages/profile_screen.dart';
import 'package:gamingpe/localization/change_language.dart';
import '../../../../core/util/app_consts.dart';
import '../../../../data.dart';
import '../../../../generated/assets.dart';
import '../../../../main.dart';
import '../../../../widgeta/custom_botto0m_nav_bar.dart';
// import '../../../sms_screen/presentation/sms_from_native.dart';
import '../manager/home_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> getShowAgentMessagesRole() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  var x = prefs.getBool('hasShowAgentMessagesRole') ?? false;
  print('hasShowAgentMessagesRole: $x');
  return x;
}

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: getShowAgentMessagesRole(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        return BlocBuilder<HomeCubit, HomeState>(
          bloc: context.read<HomeCubit>()..getIsAdmin(),
          builder: (context, state) {
            return Scaffold(
              resizeToAvoidBottomInset: false,

              ///Float button display chat only if i'm admin
              floatingActionButton: (isChatDisplayed)
                  ? (context.read<HomeCubit>().isAdmin)
                        ? FloatingActionButton(
                            onPressed: () {
                              context.read<HomeCubit>().changeTabIndex(1);
                            },
                            backgroundColor: Colors.green,
                            shape: const CircleBorder(),
                            child: Image.asset(
                              Assets.iconsLogo,
                              height: 30.h,
                              width: 30.w,
                            ),
                          )
                        : const SizedBox()
                  : (isSmsDisplayed)
                  ? FloatingActionButton(
                      backgroundColor: AppColors.primaryAppColor,
                      child: const Icon(Icons.message, color: Colors.white),
                      onPressed: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //       builder: (context) => SMSListScreen()),
                        // );
                      },
                    )
                  : const SizedBox(),
              floatingActionButtonLocation: context.read<HomeCubit>().isAdmin
                  ? FloatingActionButtonLocation.centerDocked
                  : null,
              appBar: homeAppBar(context),
              backgroundColor: AppColors.bgColor,
              body: state.connectivityStatus == 1
                  ? bodyScreens.isEmpty
                        ? const Center(child: Text("Error"))
                        : bodyScreens.elementAt(state.currentIndex)
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Assets.imagesIcNoConnection,
                            height: 300.h,
                            width: 300.w,
                            color: Theme.of(context).primaryColor,
                          ),
                          Text(
                            'No Connection'.tre,
                            style: K.blackCardBoldTextStyle,
                          ),
                        ],
                      ),
                    ),

              bottomNavigationBar: CustomBottomNavBar(
                onTap: (v) {
                  context.read<HomeCubit>().changeTabIndex(v);
                },
                currentIndex: state.currentIndex,
                bottomNavBarData: bottomNavBarData,
              ),
            );
          },
        );
      },
    );
  }
}
