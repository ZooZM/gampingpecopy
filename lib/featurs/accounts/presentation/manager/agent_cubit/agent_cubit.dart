import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'dart:developer';

import '../../../../create_bank_acc/data/model/get_all_agents_model.dart';
import '../../../../create_bank_acc/domain/use_case/create_acc_use_case.dart';


/// Abstract State for GetAllAgentsCubit
abstract class GetAllAgentsState extends Equatable {
  const GetAllAgentsState();

  @override
  List<Object?> get props => [];
}

/// Initial State
class GetAllAgentsInitial extends GetAllAgentsState {
  @override
  List<Object?> get props => [];
}

/// Loading State
class GetAllAgentsLoading extends GetAllAgentsState {
  const GetAllAgentsLoading();

  @override
  List<Object?> get props => [];
}

/// Success State
class GetAllAgentsLoadedSuccess extends GetAllAgentsState {
  final List<GetAllAgent> agents;

  const GetAllAgentsLoadedSuccess(this.agents);

  @override
  List<Object?> get props => [agents];
}

/// Error State
class GetAllAgentsLoadedError extends GetAllAgentsState {
  final String errorMessage;

  const GetAllAgentsLoadedError(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}




/// Cubit for Fetching Agents
class GetAllAgentsCubit extends Cubit<GetAllAgentsState> {
  final GetAllAgentUseCase getAllAgentUseCase;

  List<GetAllAgent>? getAllAgent;

  GetAllAgentsCubit({required this.getAllAgentUseCase})
      : super(GetAllAgentsInitial()){
    getAllAgentsList();
  }

  Future<void> getAllAgentsList() async {
    emit(const GetAllAgentsLoading(  ));

    final result = await getAllAgentUseCase();
    log('Result: $result');

    result.whenOrNull(
      success: (data) {
        getAllAgent = data;
        log('The Agents List: $data');
        emit(GetAllAgentsLoadedSuccess(
          data,  ));
      },
      error: (message, errorList) {
        log('The Agents List:: error: $message');
        emit(GetAllAgentsLoadedError(
          message,  ));
      },
    );
  }
  @override
  Future<void> close() {
    // TODO: implement close
    return super.close();
  }

}
