
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:gamingpe/common/AppColors.dart';

import '../../generated/locale_keys.g.dart';

class ErrorDialog extends StatelessWidget {
  final String title;
  final String message;
  // final String message;
  final void Function() resetState;

  const ErrorDialog({
    super.key,
    required this.title,
    required this.message,
    required this.resetState,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Center(child: Text(title)),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(15),
        ),
      ),
      content: Text(
        ///Zeinab  Back translation
        message,
        // message.tr(context: context),
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.black),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        ElevatedButton(
          onPressed: resetState,
          child: const Text(LocaleKeys.resend_it,
            style: TextStyle(color: Colors.white),

            ///Zeinab  Back translation
            // 'close'.tr(context: context),
          ),
        ),
      ],
    );
  }
}

class EmptyDialog extends StatelessWidget {
  const EmptyDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      alignment:  Alignment.center,
      title: Center(child: Text(LocaleKeys.noData.tr())),
      content: const Text(' '),
    );
  }
}

class LoadingDialog extends StatelessWidget {
  const LoadingDialog({super.key});

  @override
  Widget build(BuildContext context) {
    // ThemeCubitCubit cubit = ThemeCubitCubit.get_address(context);
    return   Center(
      child: SizedBox(
        width: 25,
        height: 25,
        child: CircularProgressIndicator.adaptive(
          backgroundColor: AppColors.primaryAppColor,
        ),
        // child: Image.asset(
        // cubit.isLightTheme
        //     ? Assets.imagesGifsLoadingGif
        //     : Assets.imagesGifsLoadingGif1,
        // ),
      ),
    );
  }
}
