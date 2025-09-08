import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';

import '../../../../generated/assets.dart';
import '../../../../injection_contanier.dart';
import '../../../../route/paths.dart';
import '../../../create_bank_acc/data/model/bank_name_model.dart';
import '../../../search/presentaion/manager/search_screen_cubit.dart';
import '../../data/model/add_complain_req.dart';
import '../../data/model/complaint_bank_acc_model.dart';
import '../../data/model/complaint_model.dart';
import '../../domain/use_case/add_complain_use_case.dart';
import '../components/custom_dialoge.dart';
import '../components/success_widget.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';

part 'complaint_state.dart';

class AddComplaintCubit extends Cubit<AddComplaintState> {
  AddComplaintUseCase? useCase;

  AddComplaintCubit(this.useCase) : super(AddComplaintInitial());
  final TextEditingController titleController = TextEditingController();
  final TextEditingController detailsController = TextEditingController();
  final titleFocusNode = FocusNode();
  final detailsFocusNode = FocusNode();


  final formKey = GlobalKey<FormState>();


  List<String> selectedFileUrls = [];

  Future<void> send(BuildContext context) async {
    String?
    selectedItem = context.read<SearchScreenCubit>().selectedItem?.id;

    print('selectedItem ${ context.read<SearchScreenCubit>().selectedItem?.id}');
    if (!formKey.currentState!.validate() || selectedFiles.isEmpty) {
      emit(FormIsNotValid(message: 'Form is not valid'));
      return;
    }

    emit(LoadingButton(isLoading: true));

    await uploadFiles();

    if (state is FileUploadError) {
      emit(LoadingButton(isLoading: false));
      return;
    }

    final res = await useCase?.call(
      model: ComplaintRequest(
          complaintTitle: titleController.text,
          complaintDetails: detailsController.text,
          fileUrls: selectedFileUrls,
        bankAccountId: selectedItem??'',
      ),
    );

    res.whenOrNull(
      success: (value) {
        print('showSuccessDialog $value' );

        if(value['status']==401){

          DialogUtils.showSuccessDialog(
            context,
            onTap: () => Navigator.pop(context),
            child: SuccessWidget(
              image: Assets.iconsError,
              label: value['message'],
            ),
          );
          emit(LoadingButton(isLoading: false));
          emit(AddComplaintError(value['message']??''));
        }
         else{
        DialogUtils.showSuccessDialog(
          context,
          onTap: () async {
             selectedItem=null;

            //  await Future.delayed(const Duration(milliseconds: 2000));
            // Navigator.pushReplacementNamed(
            //     context, AppPaths.complaintListScreen,
            //     result: (route) => false);


            // sl<SearchScreenCubit>().selectedItem = null;

// 1. Pop all routes until the first route (root)
            Navigator.popUntil(context, (route) => route.isFirst);

// 2. Wait for a little while (2 seconds)
            await Future.delayed(const Duration(milliseconds: 2000));

             Navigator.pushReplacementNamed(context, AppPaths.complaintListScreen);

          },
          child: const SuccessWidget(
            image: Assets.iconsSuccess,
            label: 'Complaint Sent Successfully',
          ),
        );
        emit(LoadingButton(isLoading: false));
        emit(AddComplaintSuccess());
      }
      },
      error: (error, w) {
        DialogUtils.showSuccessDialog(
          context,
          onTap: () => Navigator.pop(context),
          child: SuccessWidget(
            image: Assets.iconsError,
            label: error,
          ),
        );
        emit(LoadingButton(isLoading: false));
        emit(AddComplaintError(error));
      },
    );
  }

  Future<void> uploadFiles() async {
    if (selectedFiles.isEmpty) {
      emit(FileUploadError("Please select at least one file."));
      return;
    }

    emit(LoadingButton(isLoading: true));
    emit(FileUploading());

    List<String> uploadedFileUrls = [];

    for (var file in selectedFiles) {
      String fileKey = "next-s3-uploads/${basename(file.path)}"; // S3 file path
      String s3Url = "https://s3.ap-south-1.amazonaws.com/payz365/$fileKey";

      try {
        var request = http.Request("PUT", Uri.parse(s3Url))
          ..headers.addAll({"Content-Type": "application/octet-stream"})
          ..bodyBytes = await file.readAsBytes();

        var response = await http.Client().send(request);

        if (response.statusCode == 200) {
          uploadedFileUrls
              .add(fileKey); // Store only the file path, not full URL
        } else {
          emit(FileUploadError("Upload failed: ${response.statusCode}"));
          return;
        }
      } catch (e) {
        emit(FileUploadError("Error: $e"));
        return;
      }

      await Future.delayed(const Duration(milliseconds: 500));
    }

    emit(FileUploadSuccess());
    emit(LoadingButton(isLoading: false));


    selectedFileUrls = uploadedFileUrls;
  }

  @override
  Future<void> close() {
    // TODO: implement close
    selectedFiles.clear();
    selectedFileUrls.clear();
    sl<SearchScreenCubit>().resetState();

    return super.close();
  }

  ///File Upload

  List<File> selectedFiles = [];

  bool _isPicking = false;

  void pickFile() async {
    if (_isPicking) return;
    _isPicking = true;

    try {
      FilePickerResult? result =
      await FilePicker.platform.pickFiles(allowMultiple: true);
      if (result != null) {
        selectedFiles.addAll(result.files.map((file) => File(file.path!)));
        emit(FilesSelected(selectedFiles: selectedFiles));
      }
    } catch (e) {
      print("Error picking file: $e");
    } finally {
      _isPicking = false; // Reset after file selection
    }
  }

  void removeFile(int index) {
    selectedFiles.removeAt(index);
    emit(FilesSelected(selectedFiles: selectedFiles));
  }

}
