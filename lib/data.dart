import 'package:flutter/material.dart';
import 'package:gamingpe/featurs/accounts/presentation/pages/accounts_screen.dart';
import 'package:gamingpe/featurs/home/presentation/widgets/home_upper_widget.dart';
import 'package:gamingpe/featurs/profile/data/model/options_list_model.dart';
import 'package:gamingpe/localization/change_language.dart';
// import 'featurs/accounts/presentaion/pages/accounts_screen.dart';
// import 'featurs/homeScreen/presentaion/pages/home_screen.dart';
// import 'featurs/profile/data/model/options_list_model.dart';
import 'generated/assets.dart';
import 'generated/locale_keys.g.dart';

//
final List bodyScreens = [
  // Container(),
  const HomeUpperWidget(),
  // // const ChatPage(),
  const AccountsScreen(),
  // const ReportsScreen(),
];
List bottomNavBarData = [
  {
    'icon': Assets.iconsHome,
    'label': LocaleKeys.home.tre,
    'active': Assets.iconsHome,
  },
  {
    'icon': 'assets/images/pngs/acc.png',
    'label': LocaleKeys.accounts.tre,
    'active': 'assets/images/pngs/acc.png',
  },
];

List<OptionsListModel> listOfOptions = [
  const OptionsListModel(
    text: 'Dashboard',
    color: Color(0xff000000),
    icon: Icons.arrow_upward,
    amount: ' ',
  ),

  const OptionsListModel(
    text: 'Manage Agents',
    color: Color(0xff478BBC),
    icon: Icons.manage_accounts_outlined,
    amount: '',
  ),

  const OptionsListModel(
    text: 'Complaints',
    color: Color(0xff456381),
    icon: Icons.inventory_rounded,
    amount: '',
  ),

  const OptionsListModel(
    text: 'Sign Out',
    color: Color(0xff000000),
    // color: Color(0xff000000),
    icon: Icons.logout_sharp,
    amount: ' ',
  ),
];

const String domainURL = "http://169.254.35.38/";

String noBalanceError = 'No Balance Availible';
