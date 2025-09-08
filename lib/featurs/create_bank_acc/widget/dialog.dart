






import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gamingpe/widgeta/custom_button.dart';
import 'package:gap/gap.dart';

import '../cubit/create_bank_acc_cubit.dart';

// class CreateBankAccountDialog extends StatelessWidget {
//   const CreateBankAccountDialog({super.key});
//
//
//   @override
//   Widget build(BuildContext context) {
//     final cubit = context.read<CreateBankAccCubit>();
//
//     return Dialog(
//       child: Padding(
//         padding: const EdgeInsets.all(AppPadding.p8),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             AutoSizeText(
//               AppStrings.chooseYourTeams,
//               style: getSemiBoldStyle(
//                   color: ColorManager.black, fontSize:12),
//             ),
//             Wrap(
//               children: AppConstants.teams.map((team) {
//                 return GestureDetector(
//                   onTap: () => cubit.toggleTeam(team),
//                   child: BlocBuilder<CreateBankAccCubit, List<String>>(
//                     builder: (context, selectedTeams) {
//                       final isSelected = selectedTeams.contains(team);
//                       return TeamItem(
//                         team: team,
//                         isSelected: selectedTeams.contains(team),
//                         onToggle: () {
//
//           if (cubit.selectedTeams.contains(team)) {
//             cubit.selectedTeams.remove(team);
//             } else {
//             cubit.selectedTeams.add(team);
//             }
//           print(cubit.selectedTeams.length);
//
//                       },
//                       );
//                     },
//                   ),
//                 );
//               }).toList(),
//             ),
//             const Gap(AppSize.s16),
//             AppButton(
//               title: AppStrings.done,
//               buttonTextStyle: getMediumStyle(color: ColorManager.white),
//               color: ColorManager.black,
//               onTap: () {
//                 Navigator.of(context).pop();
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class CreateBankAccountDialog extends StatelessWidget {
  const CreateBankAccountDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateBankAccounttCubit>();

    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AutoSizeText(
              'Select',
              style: getSemiBoldStyle(
                  color: Colors.black, fontSize: 12),
            ),
            const SizedBox(height: 20,),
            // Wrap(
            //   children: AppConstants.teams.map((team) {
            //     return BlocBuilder<CreateBankAccCubit, dynamic>(
            //       builder: (context, selectedTeams) {
            //         final isSelected = selectedTeams.contains(team);
            //         return TeamItem(
            //           team: team,
            //           isSelected: isSelected,
            //           onToggle: () => cubit.toggleTeamSelection(team),
            //         );
            //       },
            //     );
            //   }).toList(),
            // ),
            // Wrap(
            //   children: K.relatedTo.map((team) {
            //     return BlocBuilder<CreateBankAccounttCubit, AddBankAccState>(
            //       builder: (context, state) {
            //         final selectedTeams = state.teams; // Directly access the teams from the state
            //         final isSelected = selectedTeams?.contains(team);
            //
            //         return TeamItem(
            //           team: team,
            //           isSelected: isSelected??false,
            //           onToggle: () => context.read<CreateBankAccounttCubit>().toggleTeamSelection(team),
            //         );
            //       },
            //     );
            //   }).toList(),
            // ),

              const Gap(16),// Navigator.of(context).pop();
            CustomButton(text: 'Select',onPressed: (){
              Navigator.of(context).pop();

            },)
            // AppButton(
            //   title: AppStrings.done,
            //   buttonTextStyle: getMediumStyle(color: ColorManager.white),
            //   color: ColorManager.black,
            //   onTap: () {
            //
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}



TextStyle getSemiBoldStyle(
    {double fontSize = 12,
      required Color color,
      double? height,
      FontStyle? fontStyle}) {
  return _getTextStyle(
      fontSize, FontWeight.bold, color, height, fontStyle);
}



TextStyle _getTextStyle(double fontSize, FontWeight fontWeight, Color color,
    double? height, FontStyle? fontStyle) {
  return TextStyle(
      // fontFamily: FontFamily
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      height: height,
      fontStyle: fontStyle);
}