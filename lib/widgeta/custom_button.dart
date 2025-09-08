import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final bool? isValid;
  final bool? isBorder;
  final bool? isLoading;
  final String text;
  final TextStyle? style;
  final VoidCallback? onPressed;
  final Color? bg;
  final Color? borderColors;
  final Widget? widget;
  final double? height;
  final double? width;

  const CustomButton({
    super.key,
    this.isValid,
    this.bg,
    this.borderColors,
    this.height,
    this.width,
    this.isBorder,
    this.isLoading,
    this.widget,
    required this.text,
    this.style,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      absorbing: isLoading == true,
      child: Opacity(
        opacity: isValid! ? 1.0 : 0.5,
        child: isLoading == true
            ? Padding(
                padding: EdgeInsets.all(2.sp),
                // Use ScreenUtil here
                child: const CupertinoActivityIndicator(color: Colors.blue),
                // child: CircularProgressIndicator.adaptive(  ),
              )
            : Container(
                width: width ?? double.infinity,
                height: height ?? MediaQuery.of(context).size.height * .063,
                // height:height?? context.height * .063,
                decoration: BoxDecoration(
                  color:
                      bg ??
                      (isValid!
                          ?
                            // AppColors.green
                            //
                            Theme.of(context).colorScheme.tertiaryContainer
                          : Theme.of(context).colorScheme.onTertiary),
                  borderRadius: BorderRadius.circular(12.r),
                  border: (isBorder == true)
                      ? Border.all(
                          color:
                              borderColors ??
                              Colors.black.withOpacity(.5), // Border color
                          width: 1.0, // Border width
                        )
                      : null,
                ),
                child: TextButton(
                  onPressed: onPressed,
                  child:
                      widget ??
                      Text(
                        text,
                        style:
                            style ??
                            TextStyle(
                              color: Colors.white,
                              // color:
                              // Theme.of( context).colorScheme.secondary,
                              fontSize: 16.sp,
                            ),
                      ),
                ),
              ),
      ),
    );
  }
}
