import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:bloc/bloc.dart';

// Base State
abstract class BaseState extends Equatable {
  const BaseState();
  @override
  List<Object?> get props => [];
}

class BaseInitialState extends BaseState {
  const BaseInitialState();
}

class BaseLoadingState extends BaseState {
  const BaseLoadingState();
}

class BaseCompletedState<T> extends BaseState {
  final T data;
  const BaseCompletedState(this.data);

  @override
  List<Object?> get props => [data];
}

class BaseErrorState extends BaseState {
  final String? errorMessage;
  const BaseErrorState(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}

// Base Cubit
abstract class BaseCubit<T> extends Cubit<BaseState> {
  BaseCubit() : super(const BaseInitialState());

  Future<void> fetchData(Future<T> Function() request) async {
    try {
      emit(const BaseLoadingState());
      final T result = await request();
      emit(BaseCompletedState<T>(result));
    } catch (error) {
      emit(BaseErrorState(error.toString()));
    }
  }
}

//
//
// abstract class BaseState {
//   const BaseState();
// }
//
// class BaseInitialState extends BaseState {
//   const BaseInitialState();
// }
//
// class BaseLoadingSate extends BaseState {
//   final bool x;
//   const BaseLoadingSate( this. x) : super();
//
//
//   bool get isLoading => x;
//   @override
//   List<Object> get props => [x];
// }
//
// class BaseCompletedState extends BaseState {
//   dynamic data;
//   BaseCompletedState({this.data});
// }
//
// class BaseErrorState extends BaseState {
//   final String? errorMessage;
//   BaseErrorState({this.errorMessage});
// }
