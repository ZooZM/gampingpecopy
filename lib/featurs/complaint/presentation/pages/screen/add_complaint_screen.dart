import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/AppColors.dart';
import '../../../../../common/enums/input_enums.dart';
import '../../../../../core/util/app_consts.dart';
import '../../../../../core/util/validator.dart';
import '../../../../../widgeta/custom_button.dart';
import '../../../../accounts/presentation/manager/banks_names/banks_names_cubit.dart';
import '../../../../create_bank_acc/data/model/bank_name_model.dart';
import '../../../../create_bank_acc/widget/custom_drop_down.dart';
import '../../../../create_bank_acc/widget/custom_text_field.dart';
import '../../../../search/presentaion/pages/search_screen.dart';
import '../../components/file_upload_widgets.dart';
import '../../manager/complaint_cubit.dart';

class AddComplaintScreen extends StatefulWidget {
  const AddComplaintScreen({super.key});

  @override
  State<AddComplaintScreen> createState() => _AddComplaintScreenState();
}

class _AddComplaintScreenState extends State<AddComplaintScreen>
    with WidgetsBindingObserver {
  final ScrollController _scrollController = ScrollController();

  void _scrollToMiddle() {
    double middlePosition = _scrollController.position.maxScrollExtent / 2;
    _scrollController.animateTo(
      middlePosition,
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollController.dispose();
    // _focusNode.dispose();
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    final bottomInset = WidgetsBinding.instance.window.viewInsets.bottom;
    if (bottomInset > 0) {
      // Keyboard opened, scroll up
      _scrollToFocusedField();
    }
  }

  void _scrollToFocusedField() {
    Future.delayed(Duration(milliseconds: 300), () {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent / 2, // Scroll to middle
        duration: Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Add Complaint', style: K.blackCardBoldTextStyle),
        centerTitle: false,
        actions: [],
        leading: null,
      ),
      body: SingleChildScrollView(
        controller: _scrollController,

        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: BlocBuilder<AddComplaintCubit, AddComplaintState>(
            builder: (context, state) {
              final cubit = context.read<AddComplaintCubit>();
              return Form(
                key: cubit.formKey,
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: CustomTextField(
                        hintText: 'Title',
                        onChanged: (v) {},
                        controller: cubit.titleController,
                        validator: (p0) =>
                            TValidator.normalValidator(p0, hint: "Title"),
                        focusNode: cubit.titleFocusNode,
                      ),
                    ),
                    const SizedBox(height: 20),
                    BlocBuilder<AddComplaintCubit, AddComplaintState>(
                      builder: (context, state) {
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.h),
                          child: CustomTextField(
                            hintText: 'Describe your complaint',
                            maxLines: 7,
                            onChanged: (v) {},
                            controller: cubit.detailsController,
                            validator: (p0) =>
                                TValidator.normalValidator(p0, hint: "Details"),
                            focusNode: cubit.detailsFocusNode,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    SearchWidget(hint: 'Search', type: SearchType.bank),
                    const SizedBox(height: 20),

                    FilePickerButton(),
                    const UploadedFilesList(),
                    const SizedBox(height: 20),

                    BlocConsumer<AddComplaintCubit, AddComplaintState>(
                      listener: (context, state) {},
                      builder: (context, state) {
                        bool isLoading = false;
                        if (state is LoadingButton) {
                          isLoading = state.isLoading;
                        } else if (state is FileUploading) {
                          isLoading = true;
                        }
                        return CustomButton(
                          isLoading: isLoading,
                          onPressed: () {
                            context.read<AddComplaintCubit>().send(context);
                          },
                          isValid: true,
                          text: 'Send',
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                                fontSize: 16.sp,
                              ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
