import 'dart:developer';
import '../../../../bases/pagination/model/pagination_api_model.dart';
import '../../../../core/api/api_consumer.dart';
import '../../../../helper/data_state.dart';
import '../../../../networking/api_constants.dart';
import '../model/complaint_model.dart';
import '../model/get_complaint_req_model.dart';

abstract class GetComplaintRemoteDataSource {
  getComplaints({required GetComplaintReqModel req});
}

class GetComplaintRemoteDataSourceImpl implements GetComplaintRemoteDataSource {
  ApiConsumer consumer;

  GetComplaintRemoteDataSourceImpl({required this.consumer});

  @override
  // getComplaints({required GetComplaintReqModel req}) async {
  //   APiConstants.isRestrictedEndPoint=true;
  //    try {
  //     final response = await consumer.post(APiConstants.getComplaints,
  //         body: req.toMap(),
  //         formDataIsEnabled: false,
  //
  //
  //
  //     );
  //
  //     final complaintModel = ComplaintModel.fromJson(response);
  //     final List<Complaint>? list = complaintModel.data;
  //
  //     final PaginationApiModel meta = PaginationApiModel.fromJson({
  //       'total': response['total'],
  //       'pages': response['pages'],
  //       'currentPage': response['currentPage'],
  //       'hasNext': response['currentPage'] < response['pages'],
  //       'hasPrevious': response['currentPage'] > 1,
  //     });
  //
  //     return DataSuccess((meta, list));
  //   } catch (e, s) {
  //     log("### getComplaintsError",
  //         name: "get complaints error", stackTrace: s);
  //     throw e;
  //   }
  // }
  Future<DataState> getComplaints({required GetComplaintReqModel req}) async {
  // Future<DataSuccess> getComplaints({required GetComplaintReqModel req}) async {
    APiConstants.isRestrictedEndPoint = true;
    try {
      final response = await consumer.post(
        APiConstants.getComplaints,
        body: req.toMap(),
        formDataIsEnabled: false,
      );

      // التحقق مما إذا كان هناك خطأ في الاستجابة
      if (response['status'] == 401) {
        log("API Key or API Secret is missing", name: "getComplaints");
        // throw Exception("Unauthorized: API Key or API Secret is missing");
        return const DataFailedErrorMsg("Unauthorized: API Key or API Secret is missing",[]);
      }

      final complaintModel = ComplaintModel.fromJson(response);
      final List<Complaint>? list = complaintModel.data;

      final PaginationApiModel meta = PaginationApiModel.fromJson({
        'total': response['total'],
        'pages': response['pages'],
        'currentPage': response['currentPage'],
        'hasNext': response['currentPage'] < response['pages'],
        'hasPrevious': response['currentPage'] > 1,
      });

      return DataSuccess((meta, list));
    } catch (e, s) {
      return   DataFailedErrorMsg(e.toString(),[]);

      log("### getComplaintsError", name: "get complaints error", stackTrace: s);
      throw e;
    }
  }

}
