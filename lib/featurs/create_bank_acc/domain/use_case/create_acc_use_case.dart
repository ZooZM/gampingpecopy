import '../../../Bank_accounts_limited_access/domain/repositories/bank_acc_limit.dart';
import '../../data/model/craete_bank_acc_req.dart';

import '../../data/repo/create_bank_repo_imp.dart';

class CreateAccountUseCase {
  final CreateBankRepo repository;

  CreateAccountUseCase({required this.repository});

  call(CreateBankAccountReq req) async {
    return await repository.createBankAccount(req);
  }
}

class GetBanksNamesUseCase {
  final GetBanksRepo repo;

  GetBanksNamesUseCase({required this.repo});

  call() async {
    return await repo.getBanksNames();
  }
}

class GetAllAgentUseCase {
  final GetBanksRepo repo;

  GetAllAgentUseCase({required this.repo});

  call() async {
    return await repo.getAllAgents();
  }
}

class GetAllFindByVendorOrAgentUseCase {
  final GetBanksRepo repo;

  GetAllFindByVendorOrAgentUseCase({required this.repo});

  call() async {
    return await repo.findByVendorOrAgent();
  }
}

class CreateAnAgentUseCase {
  final CreateBankRepo repo;

  CreateAnAgentUseCase({required this.repo});

  call({required userName, required email, required password}) async {
    return await repo.createAgent(
        userName: userName, password: password, email: email);
  }
}

class UpdateBankAccUseCase {
  final CreateBankRepo repo;

  UpdateBankAccUseCase({required this.repo});

  call({required CreateBankAccountReq req}) async {
    return await repo.updateBankAcc(req);
  }
}
