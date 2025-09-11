import 'dart:io';
import 'package:android_intent_plus/android_intent.dart';
import 'package:android_intent_plus/flag.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../common/AppColors.dart';
import '../manager/complaint_cubit.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:path/path.dart';

class FilePickerButton extends StatelessWidget {
  const FilePickerButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 0, right: 10, bottom: 10),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.read<AddComplaintCubit>().pickFile(),
            child: Transform.rotate(
              angle: 0.5,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(
                    color:
                        (context.read<AddComplaintCubit>().state
                                is FormIsNotValid &&
                            context
                                .read<AddComplaintCubit>()
                                .selectedFiles
                                .isEmpty)
                        ? Colors.red
                        : Colors.transparent,
                  ),
                  borderRadius: BorderRadius.circular(55.0),
                  color: const Color(0xffe6ebfa),
                ),
                child: Icon(
                  Icons.attach_file_sharp,
                  // Icons.image_outlined,
                  size: 24.sp,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class UploadedFilesList extends StatelessWidget {
  const UploadedFilesList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddComplaintCubit, AddComplaintState>(
      builder: (context, state) {
        List<Widget> children = [];
        final cubit = context.read<AddComplaintCubit>();

        if (state is FilesSelected || cubit.selectedFiles.isNotEmpty) {
          children.addAll(
            List.generate(cubit.selectedFiles.length, (index) {
              File file = cubit.selectedFiles[index];
              String fileExtension = extension(file.path).toLowerCase();
              return GestureDetector(
                onTap: () async {
                  if (Platform.isAndroid) {
                    final intent = AndroidIntent(
                      action: 'action_view',
                      data: 'file://${file.path}',
                      flags: [Flag.FLAG_GRANT_READ_URI_PERMISSION],
                    );
                    await intent.launch();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "File opening not supported on this platform",
                        ),
                      ),
                    );
                  }
                  // await OpenFilex.open(file.path);
                },
                child: Stack(
                  children: [
                    Container(
                      height: 100,
                      width: 100,
                      margin: const EdgeInsets.only(top: 20, right: 10),
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.accentColor),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Center(
                        child:
                            fileExtension == ".jpg" ||
                                fileExtension == ".png" ||
                                fileExtension == ".jpeg"
                            ? Image.file(file, fit: BoxFit.contain)
                            : fileExtension == ".pdf"
                            ? Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  const Icon(
                                    Icons.picture_as_pdf_outlined,
                                    size: 50,
                                    color: Colors.blue,
                                  ),
                                  Text(
                                    basename(file.path),
                                    textAlign: TextAlign.center,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      color: AppColors.primaryColorDark,
                                      // color: AppColors.primaryColorDark,
                                    ),
                                  ),
                                ],
                              )
                            : GestureDetector(
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    const Icon(
                                      Icons.insert_drive_file,
                                      size: 50,
                                      color: Colors.blue,
                                    ),
                                    Text(
                                      basename(file.path),
                                      textAlign: TextAlign.center,
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 2,
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: AppColors.primaryColorDark,
                                      ),
                                    ),
                                  ],
                                ),
                                onTap: () async {
                                  final Uri fileUri = Uri.file(file.path);
                                  if (await canLaunchUrl(fileUri)) {
                                    await launchUrl(fileUri);
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          "Could not open file: ${file.path}",
                                        ),
                                      ),
                                    );
                                  }
                                  // await OpenFilex.open(file.path);

                                  // OpenFile.open(file.path);
                                },
                              ),
                      ),
                    ),
                    Positioned(
                      top: 10,
                      right: 0,

                      child: GestureDetector(
                        onTap: () {
                          context.read<AddComplaintCubit>().removeFile(index);
                        },
                        child: Icon(
                          Icons.cancel,
                          color: Colors.red,
                          size: 30.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          );
        }
        return Wrap(children: children);
      },
    );
  }
}
