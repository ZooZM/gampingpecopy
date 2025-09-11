import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/create_bank_acc_cubit.dart';
import 'dialog.dart';

class RelatedToWidget extends StatelessWidget {
  const RelatedToWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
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
              child: const Icon(Icons.keyboard_arrow_down, size: 20),
            ),
          ],
        ),
      ),
      // ),
    );
  }
}
