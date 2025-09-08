import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/create_bank_acc_cubit.dart';
import 'dialog.dart';

// class RelatedToWidget extends StatelessWidget {
//   const RelatedToWidget({super.key});
//
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         showDialog(
//           context: context,
//           builder: (context) => BlocProvider.value(
//             value: context.read<CreateBankAccCubit>(),
//             child: const CreateBankAccountDialog(),
//           ),
//         );
//       },
//       child: Container(
//         padding: const EdgeInsets.all(AppPadding.p16),
//         decoration: BoxDecoration(
//           border: Border.all(width: 1, color: Colors.black),
//           color: ColorManager.transparent,
//           borderRadius: BorderRadius.circular(AppSize.s10),
//         ),
//         child: Row(
//           children: [
//             Expanded(
//               child: BlocBuilder<CreateBankAccCubit, List<String>>(
//                 builder: (context, selectedTeams) {
//                   return selectedTeams.isNotEmpty
//                       ? Wrap(
//                     children: selectedTeams
//                         .map((team) => TeamItem(team))
//                         .toList(),
//                   )
//                       : Row(
//                     children: [
//                       const Icon(
//                         FontAwesomeIcons.users,
//                         size: AppSize.s16,
//                       ),
//                       // const Gap(AppSize.s16),
//                       AutoSizeText(
//                         AppStrings.chooseYourTeams,
//                         style: getRegularStyle(
//                             color: ColorManager.grey,
//                             fontSize: FontSize.s12),
//                       ),
//                     ],
//                   );
//                 },
//               ),
//             ),
//             GestureDetector(
//               onTap: () {
//                 showDialog(
//                   context: context,
//                   builder: (context) => BlocProvider.value(
//                     value: context.read<CreateBankAccCubit>(),
//                     child: const CreateBankAccountDialog(),
//                   ),
//                 );
//               },
//               child: const Icon(
//                 FontAwesomeIcons.plus,
//                 size: AppSize.s16,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
class RelatedToWidget extends StatelessWidget {
  const RelatedToWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CreateBankAccounttCubit>();

    return
      // BlocProvider<CreateBankAccCubit>(
      // create: (_) => CreateBankAccCubit(),
      // child:
      InkWell(
        onTap: () {
          showDialog(
            context: context,
            builder: (dialogContext) => BlocProvider.value(
              value: context.read<CreateBankAccounttCubit>(),
              child: const CreateBankAccountDialog(),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(width: 1, color: Colors.black),
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              // Expanded(
              //   child: BlocBuilder<CreateBankAccCubit, List<String>>(
              //     bloc: cubit,
              //
              //     builder: (context, selectedTeams) {
              //       return selectedTeams.isNotEmpty
              //           ? Wrap(
              //         children: selectedTeams
              //             .map((team) => TeamItem(
              //           team: team,
              //           isSelected: selectedTeams.contains(team),
              //           onToggle: () {
              //             cubit.toggleTeamSelection(team);
              //           },
              //         )) .toList(),
              //       ) : Row(
              //         children: [
              //           const Icon(
              //             FontAwesomeIcons.users,
              //             size: AppSize.s16,
              //           ),
              //           const SizedBox(width: 12,),
              //           AutoSizeText(
              //             AppStrings.chooseYourTeams,
              //             style: getRegularStyle(
              //                 color: ColorManager.grey,
              //                 fontSize: FontSize.s12
              //             ),
              //           ),
              //         ],
              //       );
              //     },
              //   ),
              // ),
              // Expanded(
              //   child: BlocBuilder<CreateBankAccounttCubit, AddBankAccState>(
              //     bloc: cubit,
              //     builder: (context, state) {
              //       final selectedTeams = state.teams; // Directly access 'teams' from the state
              //       return selectedTeams!.isNotEmpty
              //           ? Wrap(
              //         spacing: 8.0,
              //         runSpacing: 4.0,
              //         children: selectedTeams
              //             !.map((team) => TeamItem(
              //           team: team,
              //           isSelected: selectedTeams.contains(team),
              //           onToggle: () {
              //             cubit.toggleTeamSelection(team);
              //           },
              //         ))
              //             .toList(),
              //       )
              //           : const Row(
              //         children: [
              //           Icon(
              //             FontAwesomeIcons.users,
              //             size: 16,
              //           ),
              //           SizedBox(width: 12),
              //           AutoSizeText(
              //             "Related to",
              //             style: TextStyle(
              //               color: Colors.grey,
              //               fontSize: 12,
              //             ),
              //           ),
              //         ],
              //       );
              //     },
              //   ),
              // ),



              GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (dialogContext) => BlocProvider.value(
                      value: context.read<CreateBankAccounttCubit>(),
                      child: const CreateBankAccountDialog(),
                    ),
                  );
                },
                child:
                  const Icon(Icons.keyboard_arrow_down,

                  size: 20
                ),
              ),
            ],
          ),
        ),
      // ),
    );
  }
}
