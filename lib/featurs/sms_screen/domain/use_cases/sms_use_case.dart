import '../../../../networking/network_state.dart';
import '../../data/model/sms_res_model.dart';
import '../repo/sms_repo.dart';

class GetSmsUseCase {
  final SmsRepo repository;

  GetSmsUseCase({required this.repository});

  Future<NetworkState<List<SmsResponseModel>>> call() async {
    return await repository.getSmsData();
  }
}

class SendSmsUseCase {
  final SmsRepo repository;

  SendSmsUseCase({required this.repository});

  Future<NetworkState<dynamic>> call({
    required List<Map<String, dynamic>> messages,
  }) async {
    return await repository.sendSms(messages: messages);
  }
}
