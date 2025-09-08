







import '../../../../bases/pagination/model/main_paginate_request_entity_model.dart';
//
// class GetComplaintReqModel extends MainPaginateRequestEntityModel {
//
//
//
//   GetComplaintReqModel(super.page,);
// }

import 'package:intl/intl.dart';
class GetComplaintReqModel extends MainPaginateRequestEntityModel {
  GetComplaintReqModel(super.page)
  : super(newMap: _generateFilter());

  static Map<String, dynamic> _generateFilter() {
    final now = DateTime.now();
    final startDate = now.subtract(const Duration(days: 365));
    final endDate = now;

    return {
      "filter": {
        "startDate": DateFormat('yyyy-MM-dd').format(startDate),
        "endDate": DateFormat('yyyy-MM-dd').format(endDate),
      }
    };
  }
}