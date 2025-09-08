import 'package:gamingpe/bases/pagination/controller/pagination_controller.dart';
import 'package:gamingpe/bases/pagination/use-case/main_paginate_list_use_case.dart';
import 'package:gamingpe/bases/pagination/widgets/paginations_widgets.dart';
import 'package:gamingpe/featurs/complaint/data/model/complaint_model.dart';
import 'package:gamingpe/featurs/complaint/domain/use_case/complaint_use_case.dart';
import 'package:gamingpe/featurs/complaint/presentation/components/complaint_item.dart';

// import '../../../featurs/complaint/data/model/complaint_model.dart';
// import '../../../featurs/complaint/domain/use_case/complaint_use_case.dart';
// import '../../../featurs/complaint/presentation/components/complaint_item.dart';
// // import '../../../featurs/internal_chat/data/model/res/msg_chat_res_model_item.dart';
// // import '../../../featurs/internal_chat/domain/use_case/pagienate-use-cases/get_chat_msgs_use_case.dart';
// // import '../../../featurs/internal_chat/domain/use_case/pagienate-use-cases/get_chats_list_usecase.dart';
// // import '../../../featurs/internal_chat/presentation/widgets/message_item.dart';
// import '../controller/pagination_controller.dart';
// import '../use-case/main_paginate_list_use_case.dart';
// import '../widgets/paginations_widgets.dart';

typedef PC<T extends MainPaginateListUseCase, E> = PaginationController<T, E>;

// // typedef PaginateChatListAdminController<T extends MainPaginateListUseCase, E>
// // = PC<GetChatsListAdminUseCase, MsgChatResModelItem>;
// //
// //
// // typedef PaginateChatListAdminView = PaginationListViewInTabBar<
// //     GetChatsListAdminUseCase, MsgChatResModelItem, MessageItem>;
// //
// // typedef PaginateChatListOrdersView = PaginationListViewInTabBar<
// //     GetChatsListOrdersUseCase, MsgChatResModelItem, MessageItem>;
// //
// // typedef PaginateChatListOrdersController<T extends MainPaginateListUseCase, E>
// // = PC<GetChatsListOrdersUseCase, MsgChatResModelItem>;
// //
// // // PaginateChatListOrders
// // typedef PaginateChatMsgsController<T extends MainPaginateListUseCase, E>
// // = PC<GetChatMsgsUseCase, MsgChatResModelItem>;

// ///complaint

typedef PaginateGetListOfComplaintController<
  T extends MainPaginateListUseCase,
  E
> = PC<GetListOfComplaintsUseCase, Complaint>;

typedef PaginateGetListOfComplaintView =
    PaginationListViewInTabBar<
      GetListOfComplaintsUseCase,
      Complaint,
      ComplaintItemWidget
    >;
