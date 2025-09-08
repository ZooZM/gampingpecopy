



import '../../../../networking/network_state.dart';
 import '../../data/models/bank_account.dart';
import '../repositories/bank_acc_limit.dart';

class GetBanksUseCase {
  final GetBanksRepo repository;

  GetBanksUseCase({required this.repository});

  Future<NetworkState<List<BankAccount>>>call() async {
    return await repository.getBanks( );
  }
}
