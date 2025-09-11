import '../../../../networking/api_service.dart';
import '../../../../networking/network_state.dart';
import '../model/sms_res_model.dart';

abstract class SmsRemoteDataSource {
  Future<NetworkState<dynamic>> sendSms({
    required List<Map<String, dynamic>> messages,
  });
  Future<NetworkState<List<SmsResponseModel>>> getSmsData();
}

class SmsRemoteDataSourceImpl implements SmsRemoteDataSource {
  final ApiService consumer;

  SmsRemoteDataSourceImpl({required this.consumer});

  @override
  Future<NetworkState<dynamic>> sendSms({
    required List<Map<String, dynamic>> messages,
  }) async {
    // return await consumer.postAgentMessages(
    return await consumer.postAgentMessagesForMultipleDbs(messages: messages);
  }

  @override
  Future<NetworkState<List<SmsResponseModel>>> getSmsData() async {
    return await consumer.getSms();
  }
}
