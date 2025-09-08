
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
 import '../../route/route_pages.dart';
import '../../widgeta/contex.dart';
import '../Theme/theme_bloc/theme_bloc.dart';
import '../Theme/theme_material/dark_theme.dart';
import 'multi_provider_widget.dart';





 class GamingPeApp extends StatefulWidget {
   const GamingPeApp({super.key});

   @override
   _GamingPeAppState createState() => _GamingPeAppState();
 }

 class _GamingPeAppState extends State<GamingPeApp> with WidgetsBindingObserver {

   @override
   void initState() {
     super.initState();
     WidgetsBinding.instance.addObserver(this);
    }

   @override
   void dispose() {
     WidgetsBinding.instance.removeObserver(this);
     super.dispose();
   }

   @override
   void didChangeAppLifecycleState(AppLifecycleState state) {
     if (state == AppLifecycleState.resumed) {
       // _checkForUpdates(); // Check updates when app resumes
     }
   }
   @override
   Widget build(BuildContext context) {
     return MultiProviderWidget(
       view: BlocBuilder<ThemeBloc, ThemeState>(
         builder: (context, themeState) => MaterialApp(

           theme: themeState.themeData,
           darkTheme: DarkTheme.darkTheme,
           debugShowCheckedModeBanner: false,
           themeMode: themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
           navigatorKey: ConText.navigatorKey,
           localizationsDelegates: context.localizationDelegates,
           supportedLocales: context.supportedLocales,
           locale: context.locale,
           // home: FileUploadScreen(),
           // home: AddComplaintScreen(),
           onGenerateRoute: AppRouteManger.onGenerateRoutes,
           initialRoute: AppRouteManger.initial,
         ),
       ),
     );
   }
 }










