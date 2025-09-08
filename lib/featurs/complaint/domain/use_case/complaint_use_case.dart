import 'dart:developer';

import '../../../../bases/pagination/model/pagination_api_model.dart';
import '../../../../bases/pagination/use-case/main_paginate_list_use_case.dart';
import '../../../../core/api/api_consumer.dart';
import '../../../../helper/data_state.dart';
import '../../../../injection_contanier.dart';
import '../../../../networking/DioClient.dart';
import '../../../../networking/api_constants.dart';
import '../../../../networking/api_service.dart';
import '../../../../networking/network_state.dart';
// import '../../../internal_chat/data/model/res/msg_chat_res_model_item.dart';
import '../../data/data_source/complaint_data_source.dart';
import '../../data/model/complaint_model.dart';
import '../../data/model/get_complaint_req_model.dart';

class GetListOfComplaintsUseCase
    implements NetWorkPaginateListUseCase<Complaint, GetComplaintReqModel> {
  @override
  GetComplaintReqModel? req = GetComplaintReqModel(1);

  GetListOfComplaintsUseCase({this.req});

  @override
  Future<NetworkState<(PaginationApiModel, List<Complaint>)>> invoke(
      {GetComplaintReqModel? parm}) async {
    assert(req != null, "Request should not be null");
    parm ??= req;
    try {
      final result =
          await sl<GetComplaintRemoteDataSource>().getComplaints(req: req!);

      if (result is DataSuccess && result.data != null) {
        final (meta, list) = result.data;

        return NetworkState.success(
            data: (meta, list));
      } else {
        if(result is DataFailedErrorMsg){
        print(':::E ${result.data}  ${result.error} ${result.errorMsg}');
        return   NetworkState.error(message: ' ${result.errorMsg} ');
      }
        else{
          return   NetworkState.error(message: 'Something went wrong ');

        }
      }
    } catch (e, s) {
      return NetworkState.error(message: e.toString(), errorList: null);
    }
  }

  @override
  GetComplaintReqModel setPage(int page) {
    req!.page = page;
    req!.reqPage = page;
    return req!;
  }
}
