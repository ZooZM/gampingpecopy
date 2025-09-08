
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';



// abstract class GlobalCubit<T> extends Cubit<GlobalState<T>> {
//   GlobalCubit(GlobalState<T> initialState) : super(initialState);
//   GlobalState<T> emitLoading() {
//     return GlobalLoadingState<T>();
//   }
//   GlobalState<T> emitError(DataFailedErrorMsg errorMessage) {
//     return  GlobalErrorState<T>(errorMessage);
//   }
//   GlobalState<T> emitSuccess( T uiModel) {
//     return  GlobalSuccessState<T>(uiModel);
//   }
// }
///new

abstract class BaseCubit<T> extends Cubit<T> {
  // final T loadingState; // Accept a loading state as a parameter



  bool _isLoading = false;
  bool _isDisposed = false;

  FutureOr<void> _initState;

  BaseCubit(super.initialState);

  FutureOr<void> init();

  void load() async {
    isLoading = true;
    _initState = init();
    await _initState;
    isLoading = false;
  }

  bool get isLoading => _isLoading;
  bool get isDisposed => _isDisposed;

  dynamic get data;

  set isLoading(bool value) {
    _isLoading = value;
    if (!_isDisposed && _isLoading) {
     }
  }

  @override
  Future<void> close() async {
    _isDisposed = true;
    super.close();
  }
}
