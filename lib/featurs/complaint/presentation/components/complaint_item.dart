
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/common/AppColors.dart';
import '../../../../bases/pagination/widgets/paginations_widgets.dart';
import '../../data/model/complaint_model.dart';

class ComplaintItemWidget extends PaginationViewItem<Complaint> {

  const ComplaintItemWidget({super.key,  required super.data});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        //  Get.to(
        //       () => const MessageScreen(),
        //   binding: BindingsBuilder(
        //         () {
        //       Get.find<ChatController>()
        //         ..setChatId(data.id!)
        //         ..initChat();
        //     },
        //   ),
        // );

      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(7, 0, 7, 5),
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: 15,
            horizontal: 5,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.grey.withOpacity(.5)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                width: 5,
              ),
              const SizedBox(
                width: 5,
              ),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(data.title,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: AppColors.blackColor,

                              // color: Theme.of(context).b,
                              fontWeight: FontWeight.bold
                            )),
                        const SizedBox(
                          height: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child:
                              Text(data.details,

                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: AppColors.blackColor,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Text(
                               data.createdAtFixedDay,
                              textDirection: TextDirection.ltr,
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: Theme.of(context).primaryColor,
                              ),
                            )
                          ],
                        )
                      ])),
              const SizedBox(width: 5),
            ],
          ),
        ),
      ),
    );
  }
}
