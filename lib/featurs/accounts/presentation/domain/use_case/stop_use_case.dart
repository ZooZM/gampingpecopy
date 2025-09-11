import '../../../../Bank_accounts_limited_access/domain/repositories/bank_acc_limit.dart';
import '../entities/stop_req_model.dart';

class StopUseCase {
  final GetBanksRepo _repository;
  StopUseCase(this._repository);
  call({
    required StopAccountStatusReq stopAccountStatusReq,
    required String id,
  }) async {
    return await _repository.stop(
      stopAccountStatusReq: stopAccountStatusReq,
      id: id,
    );
  }
}
