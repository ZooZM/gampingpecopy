part of 'complaint_cubit.dart';

@immutable
sealed class AddComplaintState {}

final class AddComplaintInitial extends AddComplaintState {}

 final class LoadingButton extends AddComplaintState {
 final bool isLoading ;
 LoadingButton({required this.isLoading});
 }
 final class FormIsNotValid extends AddComplaintState {
  final  String message ;
  FormIsNotValid({required this.message});
 }


 class AddComplaintSuccess extends AddComplaintState{

 }
 class AddComplaintError extends AddComplaintState{
  final String error;
  AddComplaintError(this.error);
 }



class FileSelected extends AddComplaintState {
 final File file;
 FileSelected(this.file);
}

class FileUploading extends AddComplaintState {}

class FileUploadSuccess extends AddComplaintState {}

class FileUploadError extends AddComplaintState {
 final String message;
 FileUploadError(this.message);
}

class FilesSelected extends AddComplaintState {
 final List<File> selectedFiles;
 FilesSelected({ required this.selectedFiles});
}

class GetComplaintsLoadingState extends AddComplaintState {}
class GetComplaintsSuccessState extends AddComplaintState {
  final List<ComplaintModel> data;
  GetComplaintsSuccessState(this.data);
}
class GetComplaintsErrorState extends AddComplaintState {
  final String error;
  GetComplaintsErrorState(this.error);
}