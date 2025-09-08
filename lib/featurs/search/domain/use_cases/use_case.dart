

import '../../../../networking/network_state.dart';

import '../../../complaint/data/model/complaint_bank_acc_model.dart';
import '../repositories/search_repo.dart';

class SearchScreenUseCase {
  final SearchRepo repository;

  SearchScreenUseCase({required this.repository});

  Future<NetworkState<List<ComplaintBankAccount>>> call(s ) async {
    return await repository.getOneSearch(s);
  }

}
