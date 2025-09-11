import '../../../../networking/network_state.dart';
import '../../../accounts/data/models/find_by_vendor_model.dart';
import '../../../accounts/data/models/stop_acc_res_model.dart';
import '../../../accounts/presentation/domain/entities/stop_req_model.dart';
import '../../../create_bank_acc/data/model/bank_name_model.dart';
import '../../../create_bank_acc/data/model/get_all_agents_model.dart';
import '../../data/models/bank_account.dart';

abstract class GetBanksRepo {
  Future<NetworkState<List<BankAccount>>> getBanks();
  Future<NetworkState<List<BankNameModel>>> getBanksNames();
  Future<NetworkState<List<GetAllAgent>>> getAllAgents();
  Future<NetworkState<List<GetFindByVendorOrAgentModel>>> findByVendorOrAgent();
  Future<NetworkState<StopAccResModel>> stop({
    required StopAccountStatusReq stopAccountStatusReq,
    required String id,
  });
}
