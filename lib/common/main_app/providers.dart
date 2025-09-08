import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gamingpe/featurs/accounts/presentation/manager/accounts_cubit/accounts_cubit.dart';
import 'package:gamingpe/featurs/create_bank_acc/cubit/create_bank_acc_cubit.dart';
import 'package:gamingpe/featurs/search/presentaion/manager/search_screen_cubit.dart';
// // import '../../Scraping/cubit/web_view_cubit.dart';
// import '../../featurs/Bank_accounts_limited_access/presentation/controller/bank_accounts_cubit.dart';
// import '../../featurs/accounts/presentaion/manager/accounts_cubit/accounts_cubit.dart';
// import '../../featurs/accounts/presentaion/manager/agent_cubit/agent_cubit.dart';
// import '../../featurs/accounts/presentaion/manager/banks_names/banks_names_cubit.dart';
// import '../../featurs/add_bank_account/presentation/cubit/create_bank_acc_cubit.dart';
import '../../featurs/auth/presentation/manager/login_cubit.dart';

// import '../../featurs/complaint/presentation/manager/complaint_cubit.dart';
// import '../../featurs/create_bank_acc/cubit/create_bank_acc_cubit.dart';
// import '../../featurs/create_bank_acc/cubit/drop_down/drop_down_cubit.dart';
//  // import '../../featurs/profile/presentaion/manager/profile_cubit/profile_cubit.dart';
// import '../../featurs/profile/presentaion/manager/profile_cubit/profile_cubit.dart';
// import '../../featurs/search/presentaion/manager/search_screen_cubit.dart';
// import '../../featurs/sms_screen/presentation/manager/sms_cubit.dart';
//  import '../../featurs/home/presentaion/manager/home_cubit.dart';
import '../../featurs/onboarding/controller/cubit/on_boarding_controller_cubit.dart';
//  import '../../featurs/transactions/presentaion/manager/transaction_cubit/transactions_cubit.dart';
import '../../injection_contanier.dart' as di;
import '../../localization/cubit/localization_cubit.dart';
import '../Theme/theme_bloc/theme_bloc.dart';

class Providers {
  static get getProviders => [
    BlocProvider<OnBoardingControllerCubit>(
      create: (_) => di.sl<OnBoardingControllerCubit>(),
    ),
    // BlocProvider<HomeCubit>(create: (_) => di.sl<HomeCubit>()),
    BlocProvider<ThemeBloc>(create: (_) => di.sl<ThemeBloc>()),
    BlocProvider<LoginCubit>(create: (_) => di.sl<LoginCubit>()),
    BlocProvider<LocalizationCubit>(create: (_) => di.sl<LocalizationCubit>()),
    //  BlocProvider<TransactionsCubit>( create: (_) => di.sl<TransactionsCubit>()),
    // BlocProvider<GetAllAgentsCubit>( create: (_) => di.sl<GetAllAgentsCubit>()),
    BlocProvider<AccountsCubit>(create: (_) => di.sl<AccountsCubit>()),
    // BlocProvider<ProfileCubit>( create: (_) => di.sl<ProfileCubit>()),
    // BlocProvider<BankAccountCubit>( create: (_) => di.sl<BankAccountCubit>()),
    // BlocProvider<SmsCubit>( create: (_) => di.sl<SmsCubit>()),
    // BlocProvider<BanksNamesCubit>( create: (_) => di.sl<BanksNamesCubit>()),
    // BlocProvider<DropdownCubit>( create: (_) => di.sl<DropdownCubit>()),
    // BlocProvider<CreateBankAccCubit>( create: (_) => di.sl<CreateBankAccCubit>()),
    BlocProvider<CreateBankAccounttCubit>(
      create: (_) => di.sl<CreateBankAccounttCubit>(),
    ),
    // BlocProvider<AddComplaintCubit>( create: (_) => di.sl<AddComplaintCubit>()),
    // // BlocProvider<ChatCubit>( create: (_) => di.sl<ChatCubit>()),
    // // BlocProvider<WebViewCubit>( create: (_) => di.sl<WebViewCubit>()),
    BlocProvider<SearchScreenCubit>(create: (_) => di.sl<SearchScreenCubit>()),
  ];
}
