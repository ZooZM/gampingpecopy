


import '../../../../networking/api_service.dart';
import '../../../../networking/network_state.dart';
import '../model/add_complain_req.dart';

abstract class AddComplaintRepo {
  Future<NetworkState> addComplaint({required ComplaintRequest req}) ;

}
class AddComplaintRepoImp extends AddComplaintRepo {
  ApiService service;

  AddComplaintRepoImp(this.service);


  @override
  Future<NetworkState> addComplaint({required ComplaintRequest req}) async{
    return await service.addComplaint(req: req);
  }

}

