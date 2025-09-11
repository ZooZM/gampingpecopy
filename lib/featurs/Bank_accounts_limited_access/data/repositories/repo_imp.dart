import 'package:gamingpe/featurs/accounts/data/models/find_by_vendor_model.dart';
import 'package:gamingpe/featurs/accounts/presentation/domain/entities/stop_req_model.dart';
import 'package:gamingpe/featurs/create_bank_acc/data/model/bank_name_model.dart';

import '../../../../networking/network_state.dart';
import '../../../accounts/data/models/stop_acc_res_model.dart';
import '../../../create_bank_acc/data/model/get_all_agents_model.dart';
import '../../domain/repositories/bank_acc_limit.dart';
import '../data_sources/remote_data_source.dart';
import '../models/bank_account.dart';

class GetBanksRepoImp implements GetBanksRepo {
  final GetBanksRemoteDataSource _remoteDataSource;
  GetBanksRepoImp(this._remoteDataSource);

  @override
  Future<NetworkState<List<BankAccount>>> getBanks() {
    return _remoteDataSource.getBanks();
  }

  @override
  Future<NetworkState<List<BankNameModel>>> getBanksNames() {
    return _remoteDataSource.getBanksNames();
  }

  @override
  Future<NetworkState<List<GetAllAgent>>> getAllAgents() async {
    return await _remoteDataSource.getAllAgents();
  }

  @override
  Future<NetworkState<List<GetFindByVendorOrAgentModel>>>
  findByVendorOrAgent() async {
    return await _remoteDataSource.findByVendorOrAgent();
  }

  @override
  Future<NetworkState<StopAccResModel>> stop({
    required StopAccountStatusReq stopAccountStatusReq,
    required String id,
  }) async {
    return _remoteDataSource.stop(
      stopAccountStatusReq: stopAccountStatusReq,
      id: id,
    );
  }
}
