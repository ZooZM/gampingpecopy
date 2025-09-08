part of 'home_cubit.dart';


// class HomeState extends Equatable {
//   final int currentIndex;
//   final int connectivityStatus;
//
//   HomeState({
//     this.currentIndex = 0,
//     this.connectivityStatus = 1,
//   });
//
//   HomeState copyWith({int? currentIndex, int? connectivityStatus}) {
//     return HomeState(
//       currentIndex: currentIndex ?? this.currentIndex,
//       connectivityStatus: connectivityStatus ?? this.connectivityStatus,
//     );
//   }
//
//   @override
//   List<Object?> get props => [currentIndex, connectivityStatus];
// }
class HomeState extends Equatable {
  final int currentIndex;
  final int connectivityStatus;
  final bool isAgent; // Add this flag

  const HomeState({
    this.currentIndex = 0,
    this.connectivityStatus = 1,
    this.isAgent = true, // Default to true
  });

  HomeState copyWith({
    int? currentIndex,
    int? connectivityStatus,
    bool? isAgent,
  }) {
    return HomeState(
      currentIndex: currentIndex ?? this.currentIndex,
      connectivityStatus: connectivityStatus ?? this.connectivityStatus,
      isAgent: isAgent ?? this.isAgent,
    );
  }

  @override
  List<Object?> get props => [currentIndex, connectivityStatus, isAgent];
}

class HomeInitial extends HomeState {}

class GetIsAgentStatusSuccess extends HomeState {
  @override
  final bool isAgent;

  const GetIsAgentStatusSuccess({required this.isAgent}) : super();

  @override
  List<Object?> get props => [isAgent, ...super.props]; // Include props from HomeState
}
class GetUserNameSuccess extends HomeState {
  final String username;

  const GetUserNameSuccess({required this.username});
}

class GetUserNameError extends HomeState {
  final String errorMessage;

  const GetUserNameError({required this.errorMessage});
}
class GetIsAgentStatusError extends HomeState {
  final String errorMessage;

  const GetIsAgentStatusError({required this.errorMessage}) : super();

  @override
  List<Object?> get props => [errorMessage, ...super.props]; // Include props from HomeState
}

class GetIsAdminStatusSuccess extends HomeState {
  final bool isAdmin;

  const GetIsAdminStatusSuccess({required this.isAdmin});
}

class GetIsAdminStatusError extends HomeState {
  final String errorMessage;

  const GetIsAdminStatusError({required this.errorMessage});
}

class GetIsAdminStatusLoading extends HomeState {}