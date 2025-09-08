part of 'profile_cubit.dart';

@immutable
sealed class ProfileState {}

/// Initial state when the ProfileCubit is first created
final class ProfileInitial extends ProfileState {}
final class GetAppVersionSuccess extends ProfileState {
  final String version;

  GetAppVersionSuccess({required this.version});
}
final class GetAppVersionError extends ProfileState {}

/// State when the username is successfully retrieved
final class GetUserNameSuccess extends ProfileState {
  final String username;

  GetUserNameSuccess({required this.username});
}

/// State when there is an error in fetching the username
final class GetUserNameError extends ProfileState {
  final String errorMessage;

  GetUserNameError({required this.errorMessage});
}

/// Optional: State for indicating a loading state (useful for UI feedback)
final class GetUserNameLoading extends ProfileState {}
