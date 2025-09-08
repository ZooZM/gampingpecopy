


import '../../data/model/add_complain_req.dart';
import '../../data/repo/com_repo_imp.dart';
import '../../data/repo/complaint_repo.dart';


class AddComplaintUseCase {
  final AddComplaintRepo repo;
  AddComplaintUseCase(this.repo);

  call({ComplaintRequest? model}) async {
    return await repo.addComplaint(req: model!);
  }
}

