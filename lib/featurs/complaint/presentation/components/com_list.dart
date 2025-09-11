import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../bases/pagination/state/pagination_bloc_state.dart';
import '../../../../bases/pagination/typedef/page_typedef.dart';
import '../../../../bases/pagination/widgets/paginations_widgets.dart';
import '../../data/model/get_complaint_req_model.dart';
import '../../domain/use_case/complaint_use_case.dart';
import 'complaint_item.dart';

class ComplaintList extends StatelessWidget {
  const ComplaintList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PaginateGetListOfComplaintController(
        GetListOfComplaintsUseCase(req: GetComplaintReqModel(1)),
      )..startInitData(),
      child:
          BlocBuilder<
            PaginateGetListOfComplaintController,
            PaginationBlocState
          >(
            builder: (context, state) {
              return PaginateGetListOfComplaintView(
                listPadding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 5,
                ),
                paginatedLst: (list) =>
                    SmartRefresherApp<PaginateGetListOfComplaintController>(
                      controller:
                          BlocProvider.of<PaginateGetListOfComplaintController>(
                            context,
                          ),
                      list: list,
                    ),
                child: (entity) => ComplaintItemWidget(data: entity),
              );
            },
          ),
    );
  }
}
