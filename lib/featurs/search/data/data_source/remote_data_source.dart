import '../../../../networking/api_service.dart';
import '../../../../networking/network_state.dart';
import '../../../complaint/data/model/complaint_bank_acc_model.dart';

abstract class GetSearchedItemRemoteDataSource {
  Future<NetworkState<List<ComplaintBankAccount>>> getOneSearch(String search);
}

class GetSearchedItemRemoteDataSourceImpl
    implements GetSearchedItemRemoteDataSource {
  ApiService consumer;

  GetSearchedItemRemoteDataSourceImpl({required this.consumer});

  @override
  Future<NetworkState<List<ComplaintBankAccount>>> getOneSearch(String search) async {
    return await consumer.getOneSearch(search);
  }
}
