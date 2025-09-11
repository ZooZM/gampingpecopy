import '../../../../networking/network_state.dart';
import '../../../complaint/data/model/complaint_bank_acc_model.dart';
import '../../domain/repositories/search_repo.dart';
import '../data_source/remote_data_source.dart';

class SearchRepoImp implements SearchRepo {
  final GetSearchedItemRemoteDataSource _remoteDataSource;

  SearchRepoImp(this._remoteDataSource);
  @override
  Future<NetworkState<List<ComplaintBankAccount>>> getOneSearch(
    String search,
  ) async {
    return _remoteDataSource.getOneSearch(search);
  }
}
