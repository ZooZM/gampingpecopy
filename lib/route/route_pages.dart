import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gamingpe/featurs/accounts/data/models/find_by_vendor_model.dart';
import 'package:gamingpe/featurs/accounts/presentation/manager/accounts_cubit/accounts_cubit.dart';
import 'package:gamingpe/featurs/accounts/presentation/pages/account_details_screen.dart';
import 'package:gamingpe/featurs/accounts/presentation/pages/accounts_screen.dart';
import 'package:gamingpe/featurs/auth/domain/entities/user_entity.dart';
import 'package:gamingpe/featurs/complaint/presentation/manager/complaint_cubit.dart';
import 'package:gamingpe/featurs/complaint/presentation/pages/screen/add_complaint_screen.dart';
import 'package:gamingpe/featurs/complaint/presentation/pages/screen/complaint_list_screen.dart';
import 'package:gamingpe/featurs/home/presentation/pages/home.dart';
import 'package:gamingpe/featurs/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:gamingpe/featurs/profile/presentation/pages/profile_screen.dart';
import '../featurs/auth/presentation/manager/login_cubit.dart';
import '../featurs/auth/presentation/pages/login/login_screen.dart';
import '../featurs/home/presentation/manager/home_cubit.dart';
import '../featurs/onboarding/presentation/onbarding.dart';
import '../injection_contanier.dart';
import '../featurs/onboarding/controller/cubit/on_boarding_controller_cubit.dart';
import '../featurs/onboarding/presentation/splash.dart';
import 'paths.dart';

class AppRouteManger {
  static String get initial {
    return AppPaths.splash;
  }

  static Route onGenerateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case AppPaths.splash:
        return _materialRoute(
          BlocProvider(
            create: (context) => OnBoardingControllerCubit(
              getTokenUseCase: sl(),
              sendSmsService: sl(),
              getAppVersionUseCase: sl(),
              getAppVersionFromDBUseCase: sl(),
            ),
            child: const SplashScreen(),
          ),
        );
      case AppPaths.onboarding:
        return _materialRoute(
          BlocProvider(
            create: (context) => OnBoardingControllerCubit(
              getTokenUseCase: sl(),
              sendSmsService: sl(),
              getAppVersionUseCase: sl(),
              getAppVersionFromDBUseCase: sl(),
            ),
            child: const OnBoardingScreen(),
          ),
        );

      case AppPaths.home:
        return _materialRoute(
          BlocProvider<HomeCubit>(
            create: (context) => HomeCubit(
              sl(),
              sl(),
              UserLoginModel(),
              // ,sl()
            ),
            child: const Home(),
          ),
        );

      case AppPaths.loginScreen:
        return _materialRoute(
          BlocProvider(
            create: (context) =>
                LoginCubit(sl(), sl(), sl(), sl(), sl(), sl(), sl(), sl()),
            child: const LoginScreen(),
          ),
        );

      case AppPaths.profileScreen:
        return _materialRoute(
          BlocProvider(
            create: (context) => ProfileCubit(sl(), sl()),
            child: const ProfileScreen(),
          ),
        );
      case AppPaths.complaintScreen:
        return _materialRoute(
          BlocProvider(
            create: (context) => AddComplaintCubit(sl()),
            child: const AddComplaintScreen(),
          ),
        );

      case AppPaths.complaintListScreen:
        return _materialRoute(
          BlocProvider(
            create: (context) => AddComplaintCubit(sl()),
            child: const ComplaintListScreen(),
          ),
        );
      case AppPaths.detailsScreen:
        var args = settings.arguments as Map<String, dynamic>? ?? {};
        return _materialRoute(
          BlocProvider(
            create: (context) => AccountsCubit(sl(), sl(), sl()),
            child: AccountDetailsScreen(
              accountModel:
                  args['accountModel'] as GetFindByVendorOrAgentModel? ??
                  sl<GetFindByVendorOrAgentModel>(),
              statusLive: args['statusLive'] as int? ?? 0,
            ),
          ),
        );
      case AppPaths.accountsScreen:
        return _materialRoute(
          BlocProvider(
            create: (context) =>
                AccountsCubit(sl(), sl(), sl()), // Dependency Injection
            child: const AccountsScreen(),
          ),
        );

      default:
        return _materialRoute(const Scaffold());
    }
  }

  static Route<dynamic> _materialRoute(Widget view) {
    return MaterialPageRoute(builder: (_) => view);
    // return MaterialPageRoute(builder: (_) => ChuckerFlutterPage(child: view));
  }
}
