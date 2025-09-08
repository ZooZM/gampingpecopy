




import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/AppColors.dart';
import '../../../../core/util/validator.dart';
import '../../data/models/find_by_vendor_model.dart';
import '../manager/accounts_cubit/accounts_cubit.dart';

class DisplayStopDialog extends StatelessWidget {
  // final TextEditingController noteController ;
  final GetFindByVendorOrAgentModel model ;
    const DisplayStopDialog({super.key ,
    // required this.noteController,
    required this.model,

  });
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountsCubit, AccountsState>(builder: (context, state) {
      final cubit = context.read<AccountsCubit>();

      return AlertDialog(
        backgroundColor: Colors.white,
      title: Text(
        'Add a Note',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
      ),
      content:  Form(
        key:  cubit.noteFormKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Please add your note below:',
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
            ),
            SizedBox(height: 10.sp),
            TextFormField(
              controller:  cubit.noteController,
               focusNode: cubit.noteFocusNode,
               onEditingComplete: () {
                cubit.validateNote( model);
              },
              onFieldSubmitted: (v) => cubit.validateNote(model),
              validator: (value) => TValidator.normalValidator(
                value,
                hint: 'note',
              ),
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Enter your note here...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                contentPadding: EdgeInsets.all(10.sp),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: const Text(
            'Cancel',
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
          ),
        ),
        // BlocBuilder<AccountsCubit, AccountsState>(
        //   builder: (context, state) {
        //
        //     return    TextButton(
        //       onPressed: () {
        //         print(' model ${state}');
        //
        //         cubit.validateNote(model);
        //       },
        //       child: (state is StopAccountLoadedState) ?
        //       const CircularProgressIndicator(color: Colors.white,):Text(
        //         'Submit',
        //         style:
        //         TextStyle(
        //           color: AppColors.primaryAppColor,
        //           fontWeight: FontWeight.bold,
        //
        //         ),
        //       ),
        //     );
        //   },
        // ),

        BlocConsumer<AccountsCubit, AccountsState>(
          listener: (context, state) async {
            if (state is StopAccountErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.errorMessage),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
          builder: (context, state) {
            return TextButton(
              onPressed: (state is StopAccountLoadingState)
                  ? null
                  : () async {
                      print('Model: $state');
                      cubit.validateNote(model);
                    },
                    child: (state is StopAccountLoadingState)
                        ? const CircularProgressIndicator(color: Colors.white)
                        :
                    Text(
                      'Submit',
                        style: TextStyle(
                          color: AppColors.primaryAppColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
            );
          },
        ),

      ],
    );
    });
  }
}