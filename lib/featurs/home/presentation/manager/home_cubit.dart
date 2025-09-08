import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/domain/entities/user_entity.dart';
import '../../../auth/domain/use_cases/get_auth_data.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetIsAgentUseCase getIsAgentUseCase;
  final GetIsAdminUseCase getIsAdminUseCase;
  final UserLoginModel? loggedInUser;

  HomeCubit(this.getIsAgentUseCase, this.getIsAdminUseCase, this.loggedInUser)
    : super(const HomeState()) {
    _init();
  }

  Future<void> _init() async {
    await getIsAgent();
  }

  Future<void> getIsAgent() async {
    try {
      print('Calling GetIsAgentUseCase...');
      final result = await getIsAgentUseCase();
      emit(GetIsAgentStatusSuccess(isAgent: result));
    } catch (error) {
      print('Error in GetIsAgentUseCase: $error');
      emit(GetIsAgentStatusError(errorMessage: error.toString()));
    }
  }

  bool isAdmin = false;
  getIsAdmin() async {
    try {
      emit(GetIsAdminStatusLoading());
      final result = await getIsAdminUseCase();
      print('Calling getIsAdminUseCase.. $result.');
      isAdmin = result;
      emit(GetIsAdminStatusSuccess(isAdmin: result));
    } catch (error) {
      print('Error in getIsAdminUseCase: $error');
      emit(GetIsAdminStatusError(errorMessage: error.toString()));
    }
  }

  static HomeCubit get(context) => BlocProvider.of<HomeCubit>(context);

  void changeTabIndex(int index) {
    emit(state.copyWith(currentIndex: index));
  }

  void updateConnectivity(int status) {
    emit(state.copyWith(connectivityStatus: status));
  }
}
