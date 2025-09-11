import '../../../../networking/api_service.dart';
import '../../../../networking/network_state.dart';
import '../../../accounts/data/models/find_by_vendor_model.dart';
import '../../../accounts/data/models/stop_acc_res_model.dart';
import '../../../accounts/presentation/domain/entities/stop_req_model.dart';
import '../../../create_bank_acc/data/model/bank_name_model.dart';
import '../../../create_bank_acc/data/model/get_all_agents_model.dart';
import '../models/bank_account.dart';

abstract class GetBanksRemoteDataSource {
  Future<NetworkState<List<BankAccount>>> getBanks();

  Future<NetworkState<List<BankNameModel>>> getBanksNames();

  Future<NetworkState<List<GetAllAgent>>> getAllAgents();
  Future<NetworkState<List<GetFindByVendorOrAgentModel>>> findByVendorOrAgent();
  Future<NetworkState<StopAccResModel>> stop({
    required StopAccountStatusReq stopAccountStatusReq,
    required String id,
  });
}

class GetBanksRemoteDataSourceImpl implements GetBanksRemoteDataSource {
  ApiService consumer;

  GetBanksRemoteDataSourceImpl({required this.consumer});

  @override
  Future<NetworkState<List<BankAccount>>> getBanks() async {
    return await consumer.getBankAccounts();
  }

  @override
  Future<NetworkState<List<BankNameModel>>> getBanksNames() async {
    return await consumer.getBank();
  }

  @override
  Future<NetworkState<List<GetAllAgent>>> getAllAgents() async {
    return await consumer.getAllAgents();
  }

  @override
  Future<NetworkState<List<GetFindByVendorOrAgentModel>>>
  findByVendorOrAgent() async {
    return await consumer.findByVendorOrAgent();
  }

  @override
  Future<NetworkState<StopAccResModel>> stop({
    required StopAccountStatusReq stopAccountStatusReq,
    required String id,
  }) async {
    return consumer.stopOnAllEnvironments(
      stopAccountStatusReq: stopAccountStatusReq,
      id: id,
    );
  }
}
