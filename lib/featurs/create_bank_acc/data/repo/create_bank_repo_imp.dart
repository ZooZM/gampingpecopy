
import '../../../../networking/network_state.dart';
import '../../../accounts/data/models/stop_acc_res_model.dart';
import '../../../profile/data/model/create_agent_res.dart';
import '../data_source/craet_bank_acc_data_source.dart';
import '../model/craete_bank_acc_req.dart';
import '../model/create_bank_Acc_res.dart';

abstract class CreateBankRepo {
  Future<NetworkState<CreateAccRes >> createBankAccount(CreateBankAccountReq createBankAccountReq)  ;
  Future<NetworkState<CreateAgentRes >> createAgent(  { required userName ,required email , required password}) ;
  Future<NetworkState< StopAccResModel>> updateBankAcc( CreateBankAccountReq createBankAccountReq) ;
}

class CreateBankRepoImp implements CreateBankRepo {
  final CreateBankAccRemoteDataSource _remoteDataSource;
  CreateBankRepoImp(this._remoteDataSource);


  @override
  Future<NetworkState<CreateAccRes >> createBankAccount(CreateBankAccountReq createBankAccountReq) async {
    return await _remoteDataSource.createBankAccount(createBankAccountReq );

  }


  @override
  Future<NetworkState<CreateAgentRes>> createAgent({required userName, required email, required password}) async {
    return await _remoteDataSource.createAgent( userName: userName,email: email,password: password );
  }

  @override
  Future<NetworkState< StopAccResModel>> updateBankAcc( CreateBankAccountReq createBankAccountReq) async{

    return await _remoteDataSource.updateBankAcc(createBankAccountReq );

  }
}
