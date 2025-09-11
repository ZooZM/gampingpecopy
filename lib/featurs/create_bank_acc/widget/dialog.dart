import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:gamingpe/widgeta/custom_button.dart';
import 'package:gap/gap.dart';

class CreateBankAccountDialog extends StatelessWidget {
  const CreateBankAccountDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AutoSizeText(
              'Select',
              style: getSemiBoldStyle(color: Colors.black, fontSize: 12),
            ),
            const SizedBox(height: 20),

            const Gap(16), // Navigator.of(context).pop();
            CustomButton(
              text: 'Select',
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}

TextStyle getSemiBoldStyle({
  double fontSize = 12,
  required Color color,
  double? height,
  FontStyle? fontStyle,
}) {
  return _getTextStyle(fontSize, FontWeight.bold, color, height, fontStyle);
}

TextStyle _getTextStyle(
  double fontSize,
  FontWeight fontWeight,
  Color color,
  double? height,
  FontStyle? fontStyle,
) {
  return TextStyle(
    fontSize: fontSize,
    color: color,
    fontWeight: fontWeight,
    height: height,
    fontStyle: fontStyle,
  );
}
