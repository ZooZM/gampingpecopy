import '../../../../networking/api_service.dart';
import '../../../../networking/network_state.dart';
import '../../../accounts/data/models/stop_acc_res_model.dart';
import '../../../profile/data/model/create_agent_res.dart';
import '../model/craete_bank_acc_req.dart';
import '../model/create_bank_Acc_res.dart';

abstract class CreateBankAccRemoteDataSource {
  Future<NetworkState<CreateAccRes>> createBankAccount(
    CreateBankAccountReq createBankAccountReq,
  );
  Future<NetworkState<CreateAgentRes>> createAgent({
    required userName,
    required email,
    required password,
  });

  Future<NetworkState<StopAccResModel>> updateBankAcc(
    CreateBankAccountReq createBankAccountReq,
  );
}

class CreateBankAccRemoteDataSourceImpl
    implements CreateBankAccRemoteDataSource {
  ApiService consumer;

  CreateBankAccRemoteDataSourceImpl({required this.consumer});

  @override
  Future<NetworkState<CreateAccRes>> createBankAccount(
    CreateBankAccountReq createBankAccountReq,
  ) async {
    return await consumer.createBankAccount(createBankAccountReq);
  }

  @override
  Future<NetworkState<CreateAgentRes>> createAgent({
    required userName,
    required email,
    required password,
  }) async {
    return await consumer.createAgent(
      userName: userName,
      email: email,
      password: password,
    );
  }

  @override
  Future<NetworkState<StopAccResModel>> updateBankAcc(
    CreateBankAccountReq createBankAccountReq,
  ) async {
    return await consumer.updateBankAcc(createBankAccountReq);
  }
}
