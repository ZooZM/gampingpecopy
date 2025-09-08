
 import '../../../../networking/network_state.dart';
import '../../../complaint/data/model/complaint_bank_acc_model.dart';



abstract class SearchRepo {

  Future<NetworkState<List<ComplaintBankAccount> >> getOneSearch(String search) ;
}

