import '../../../../networking/network_state.dart';
import '../../data/data_source/remote_data_source.dart';
import '../../data/model/sms_res_model.dart';

abstract class SmsRepo {
  Future<NetworkState<List<SmsResponseModel>>> getSmsData();
  Future<NetworkState<dynamic>> sendSms({
    required List<Map<String, dynamic>> messages,
  });
}

class SmsRepoImp implements SmsRepo {
  final SmsRemoteDataSource _remoteDataSource;

  SmsRepoImp(this._remoteDataSource);

  @override
  Future<NetworkState<List<SmsResponseModel>>> getSmsData() async {
    return await _remoteDataSource.getSmsData();
  }

  @override
  Future<NetworkState<dynamic>> sendSms({
    required List<Map<String, dynamic>> messages,
  }) async {
    return await _remoteDataSource.sendSms(messages: messages);
  }
}
