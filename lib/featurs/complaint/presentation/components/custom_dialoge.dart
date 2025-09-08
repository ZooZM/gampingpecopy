
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
  import 'package:flutter_svg_provider/flutter_svg_provider.dart';

import '../../../../common/AppColors.dart';
import '../../../../localization/cubit/localization_cubit.dart';
import '../../../../localization/cubit/localization_state.dart';
import '../../../../widgeta/custom_button.dart'; // Import this package

class DialogUtils {
  static final DialogUtils _instance = DialogUtils.internal();

  DialogUtils.internal();

  factory DialogUtils() => _instance;

  static void showCustomDialog(BuildContext context,
      {Function()? onTap, String? label, bool? showIcon = false}) {
    showDialog(
        context: context,
        builder: (_) {
          return Dialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              child: SizedBox(
                width: 300,
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  const SizedBox(height: 20),
                  showIcon!
                      ?   CircleAvatar(
                          radius: 30,
                          backgroundColor: AppColors.primaryAppColor,
                          child: Icon(
                            Icons.contact_support,
                            size: 50,
                            color: AppColors.whiteColor,
                          ),
                        )
                      : const SizedBox(),
                  Padding(
                    padding: const EdgeInsets.all(5),
                    child: Text(label!,

                        textAlign: TextAlign.center),
                  ),
                  const Divider(height: 0, color: Colors.grey),
                  Row(children: [
                    Expanded(
                        child: InkWell(
                            onTap: onTap,
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(10))),
                              child: Text(
                            'yes'
                              ),
                            ))),
                    Expanded(
                        child: InkWell(
                      onTap: () => Navigator.pop(
                        context,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        alignment: Alignment.center,
                        child: Text('No',
                            style: TextStyle( color: Colors.white)),
                      ),
                    )),
                  ]),
                ]),
              ));
        });
  }

  static void showCustomLanguageDialog(BuildContext context) {
    showDialog(
        context: context,
        builder: (_) {
          return Dialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              child: SizedBox(
                width: 350,
                child: BlocBuilder<LocalizationCubit, LocalizationState>(
                    builder: (context, state) =>
                        Column(mainAxisSize: MainAxisSize.min, children: [
                          const SizedBox(height: 20),
                            CircleAvatar(
                            radius: 30,
                            backgroundColor: AppColors.primaryAppColor,
                            child: Icon(
                              Icons.language,
                              size: 50,
                              color: AppColors.whiteColor,
                            ),
                          ),
                          Padding(
                            padding:   EdgeInsets.all(8.sp),
                            child: Text(
                                context
                                    .read<LocalizationCubit>()
                                    .currentLang
                                    .name,
                                style: TextStyle(
                                    color: AppColors.blackColor,
                                    fontSize:7.sp),
                                textAlign: TextAlign.center),
                          ),
                          const Divider(height: 0, color: Colors.grey),
                          // Row(children: [
                          //   Expanded(
                          //       child: InkWell(
                          //           onTap: () {
                          //             context
                          //                 .read<LocalizationCubit>()
                          //                 .toEnLang(context);
                          //             Navigator.pop(context);
                          //           },
                          //           child: Container(
                          //             padding:
                          //                   EdgeInsets.all(6.sp),
                          //             alignment: Alignment.center,
                          //             decoration: const BoxDecoration(
                          //                 borderRadius: BorderRadius.only(
                          //                     bottomLeft: Radius.circular(10))),
                          //             child: Text(
                          //               LocaleKeys.en.tre,
                          //               style: tajawalBold.copyWith(
                          //                   color: AppColors.mainColor),
                          //             ),
                          //           ))),
                          //   Expanded(
                          //       child: InkWell(
                          //     onTap: () {
                          //       context
                          //           .read<LocalizationCubit>()
                          //           .toArLang(context);
                          //       Navigator.pop(context);
                          //     },
                          //     child: Container(
                          //       padding: const EdgeInsets.all(Dimensions.px6),
                          //       alignment: Alignment.center,
                          //       decoration: const BoxDecoration(
                          //           borderRadius: BorderRadius.only(
                          //               bottomRight: Radius.circular(10))),
                          //       child: Text(
                          //         LocaleKeys.ar.tre,
                          //         style: tajawalBold.copyWith(
                          //             color: AppColors.mainColor),
                          //       ),
                          //     ),
                          //   )),
                          // ]),
                        ])),
              ));
        });
  }

  static void showAnimatedDialog(BuildContext context, Widget dialog,
      {bool isFlip = false, bool dismissible = true})

  {
    showGeneralDialog(
      context: context,
      barrierDismissible: dismissible,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black.withOpacity(0.5),
      pageBuilder: (context, animation1, animation2) => dialog,
      transitionDuration: const Duration(milliseconds: 500),
      transitionBuilder: (context, a1, a2, widget) {
        if (isFlip) {
          return FadeTransition(
            opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
                CurvedAnimation(
                    parent: a1,
                    curve: const Interval(0.5, 1.0, curve: Curves.elasticOut))),
            child: widget,
          );
        } else {
          return Transform.scale(
            scale: a1.value,
            child: Opacity(
              opacity: a1.value,
              child: widget,
            ),
          );
        }
      },
    );
  }
  static void showSuccessDialog(BuildContext context,
      {Widget? child, Function()? onTap, bool? showButton = true}) {
    showDialog(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) {
          return PopScope(
            canPop: false,
            child: AlertDialog(
              backgroundColor: AppColors.whiteColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              content: SizedBox(
                height: MediaQuery.sizeOf(context).height / 2.8,
                width: MediaQuery.of(context).size.width ,
                    // AppDimensions.space(Dimensions.px1),
                child: Stack(
                  children: <Widget>[
                    Container(
                        height: MediaQuery.sizeOf(context).height / 2,
                        width: MediaQuery.of(context).size.width,
                        // decoration: BoxDecoration(
                        //   image: DecorationImage(
                        //     image: Svg('assets/images/svgs/Popup.svg'), // Use Svg instead of SvgPicture
                        //     fit: BoxFit.contain,
                        //   ),
                        // ),
                        decoration: BoxDecoration(
                            borderRadius:
                            BorderRadius.circular(15),
                            image:   const DecorationImage(
                                image: Svg("assets/svgs/Popup.svg"),
                                fit: BoxFit.contain,
                                // image:
                            // Svg('assets/images/svgs/Popup.svg')
                            )),
                        child: child),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: SizedBox(
                        width: 100,
                        child: CustomButton(
                          isValid: true,
                          onPressed: onTap,
                          text: 'Close',

                        ),
                      ),
                    )
                        ,
                  ],
                ),
              ),
            ),
          );
        });
  }
}
