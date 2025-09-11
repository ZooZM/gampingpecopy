import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/common/AppColors.dart';
import 'package:gamingpe/featurs/sms_screen/presentation/widgets/sms_tile.dart';
import 'package:gamingpe/widgeta/custom_button.dart';
import 'package:omni_datetime_picker/omni_datetime_picker.dart';
import 'dart:async'; // Import for Timer

import '../../../common/enums/input_enums.dart';
import '../../../core/util/app_consts.dart';
import '../../../helper/sms/sms_services.dart';
import '../../../injection_contanier.dart';
import 'package:animation_list/animation_list.dart';

import '../../search/presentaion/manager/search_screen_cubit.dart';
import '../../search/presentaion/pages/search_screen.dart';

class SMSListScreen extends StatefulWidget {
  const SMSListScreen({super.key});

  @override
  _SMSListScreenState createState() => _SMSListScreenState();
}

class _SMSListScreenState extends State<SMSListScreen> {
  SendSmsService smsService = SendSmsService(
    sendSmsUseCase: sl(),
    getTokenUseCase: sl(),
    getAppVersionUseCase: sl(),
  );

  List<Map<String, dynamic>> smsList = [];
  List<Map<String, dynamic>> searchList = [];
  bool isLoading = true;
  bool isSearchLoading = false;
  bool isStartSearching = false;
  bool isSubmitting = false;

  Timer? _timer;

  int? selectedMessageCount = 20;
  int selectedTimeRange = 5;
  List<Map<String, dynamic>> fullSmsList =
      []; // ✅ Stores all messages unfiltered

  @override
  void initState() {
    super.initState();
    loadSms();

    // Fetch SMS every 30 seconds
    _timer = Timer.periodic(const Duration(seconds: 30), (timer) {
      debugPrint("Fetching new SMS at ${DateTime.now()}"); // Debugging log
      loadSms();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> loadSms() async {
    setState(() {
      isLoading = true;
    });

    try {
      final messages = await smsService.fetchSMSList(
        numberOfMessages: selectedMessageCount,
      );
      final now = DateTime.now();

      final filteredMessages = messages.where((sms) {
        String? receivedDateString = sms["receivedDate"];
        String? sender = sms["address"];

        if (receivedDateString == null) return false;

        DateTime? receivedDate = DateTime.tryParse(receivedDateString);
        if (receivedDate == null) return false;

        final isInTimeRange =
            now.difference(receivedDate).inDays <= selectedTimeRange;

        return isInTimeRange;
      }).toList();

      for (var sms in filteredMessages) {
        print("From: ${sms['address']}, Body: ${sms['body']}");
      }

      setState(() {
        fullSmsList = List.from(filteredMessages); // ✅ Preserve original list
        smsList = List.from(filteredMessages); // ✅ Show initially all
        isLoading = false;
      });

      print("Fetched ${smsList.length} new messages");
    } catch (e) {
      print("Error fetching SMS: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  DateTime? _selectedStartDateTime;
  DateTime? _selectedEndDateTime;

  void _openDateTimeRangePicker() async {
    List<DateTime>? dateTimeList = await showOmniDateTimeRangePicker(
      context: context!,
      startInitialDate: DateTime.now(),
      startFirstDate: DateTime(1600).subtract(const Duration(days: 3652)),
      startLastDate: DateTime.now().add(const Duration(days: 3652)),
      endInitialDate: DateTime.now(),
      endFirstDate: DateTime(1600).subtract(const Duration(days: 3652)),
      endLastDate: DateTime.now().add(const Duration(days: 3652)),
      is24HourMode: false,
      isShowSeconds: false,
      minutesInterval: 1,
      secondsInterval: 1,
      isForce2Digits: false,
      isForceEndDateAfterStartDate: true,
      onStartDateAfterEndDateError: () {
        print('❌ Start date cannot be after end date!');
      },
      borderRadius: const BorderRadius.all(Radius.circular(16)),
      constraints: const BoxConstraints(maxWidth: 350, maxHeight: 650),
      transitionBuilder: (context, anim1, anim2, child) {
        return FadeTransition(
          opacity: anim1.drive(Tween(begin: 0, end: 1)),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 200),
      barrierDismissible: true,
      barrierColor: Colors.black54,
      startSelectableDayPredicate: (dateTime) =>
          dateTime != DateTime(2023, 2, 25), // disable Feb 25, 2023
      endSelectableDayPredicate: (dateTime) =>
          dateTime != DateTime(2023, 2, 26),
      type: OmniDateTimePickerType.dateAndTime,
      title: const Text('Select Date & Time Range'),
      titleSeparator: const Divider(),
      startWidget: const Text('Start'),
      endWidget: const Text('End'),
      separator: const SizedBox(height: 16),
      defaultTab: DefaultTab.start,
      padding: const EdgeInsets.all(16),
      insetPadding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
      theme: ThemeData(
        primaryColor: AppColors.primaryAppColor,
        scaffoldBackgroundColor: Colors.white,
        canvasColor: Colors.grey[100],
        colorScheme: ColorScheme.light(primary: AppColors.primaryAppColor),
      ),
    );

    if (dateTimeList != null && dateTimeList.length == 2) {
      setState(() {
        _selectedStartDateTime = dateTimeList[0];
        _selectedEndDateTime = dateTimeList[1];
      });
    }
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')} '
        '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      resizeToAvoidBottomInset: false,

      appBar: AppBar(
        backgroundColor: Colors.white,
        toolbarHeight: 100, // <-- Increase height here

        title: Text('SMS Screen', style: K.blackCardBoldTextStyle),
        centerTitle: false,

        actions: [
          if (_selectedStartDateTime == null || _selectedEndDateTime == null)
            ElevatedButton(
              onPressed: _openDateTimeRangePicker,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo[50],
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
              ),
              child: const Icon(Icons.calendar_month, color: Colors.indigo),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.indigo[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      RichText(
                        text: TextSpan(
                          text: 'From: ',
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 11,
                          ),
                          children: [
                            TextSpan(
                              text: _formatDateTime(_selectedStartDateTime!),
                              style: const TextStyle(
                                color: Colors.indigo,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          text: ' To:   ',
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 11,
                          ),
                          children: [
                            TextSpan(
                              text: _formatDateTime(_selectedEndDateTime!),
                              style: const TextStyle(
                                color: Colors.indigo,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 8),
                      InkWell(
                        onTap: _openDateTimeRangePicker,
                        child: const Icon(
                          Icons.edit_calendar,
                          size: 18,
                          color: Colors.indigo,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),

                Row(
                  children: [
                    searchList.isEmpty
                        ? SizedBox()
                        : Text(
                            '${searchList.length}',
                            style: K.blackExtraSmallTextField,
                          ),
                    const SizedBox(width: 4),
                    CustomButton(
                      text: 'Search',
                      height: 40,
                      isValid: true,
                      width: 100,
                      isBorder: false,
                      isLoading: isSearchLoading,
                      bg: Colors.indigo,
                      style: K.whiteExtraSmallTextField,
                      onPressed: () async {
                        if (_selectedStartDateTime != null &&
                            _selectedEndDateTime != null) {
                          setState(() {
                            isStartSearching = true;
                            isSearchLoading = true;
                          });
                          final messages = await smsService
                              .searchSmsByDateRange(
                                _selectedStartDateTime!,
                                _selectedEndDateTime!,
                                deviceInfo: {},
                                version: '',
                              );
                          setState(() {
                            searchList = messages;
                            isSearchLoading = false;
                          });
                          print('searchList length is ${searchList.length}');
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),

          K.sizedBoxW20,
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10.0, right: 10),
        child: searchList.isNotEmpty
            ? ListView.builder(
                itemCount: searchList.length,
                itemBuilder: (context, index) {
                  return SmsTile(sms: searchList[index], index: index);
                },
              )
            : (smsList.isEmpty && !isLoading) ||
                  (searchList.isEmpty &&
                      !isSearchLoading &&
                      _selectedStartDateTime != null &&
                      _selectedEndDateTime != null &&
                      isStartSearching)
            ? const Center(child: Text("No SMS messages found"))
            : (smsList.isEmpty && isLoading)
            ? const Center(child: CircularProgressIndicator())
            : buildSmsList(),
      ),
      floatingActionButton: StreamBuilder<bool>(
        stream: smsService.isLoadingStream,
        builder: (context, snapshot) {
          final isLoading = snapshot.data ?? false;
          return Container(
            height: MediaQuery.of(context).size.width * 0.13,
            width: MediaQuery.of(context).size.width * 0.4,
            margin: EdgeInsets.only(bottom: 20.h),
            child: FloatingActionButton(
              onPressed: smsList.isEmpty || isLoading
                  ? null
                  : () async {
                      if (searchList.isNotEmpty) {
                        print(' We are sending list of searched sms');
                        //sendListOfSms
                        setState(() {
                          isSubmitting = true;
                        });
                        await context.read<SearchScreenCubit>().sendListOfSms(
                          searchList,
                          context: context,
                        );

                        setState(() {
                          isSubmitting = false;
                        });
                      } else {
                        print(' We are sending selected sms');

                        smsService.submitMessagesListManual(
                          context,
                          selectedMessageCount!,
                        );
                      }
                    },
              backgroundColor: smsList.isEmpty
                  ? Colors.grey.shade300
                  : AppColors.primaryAppColor,
              child: isLoading || isSubmitting
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Text(
                      'Submit',
                      style: TextStyle(
                        color: smsList.isEmpty ? Colors.grey.shade400 : null,
                      ),
                    ),
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
    );
  }

  Widget buildSmsList() {
    return Column(
      children: [
        SearchWidget<Map<String, dynamic>>(
          hint: 'Search For a Message Provider',
          type: SearchType.message,
          smsData: smsList,
          onItemSelected: (senderInfo) {
            final sender = senderInfo['name'];
            smsList = smsList.where((sms) => sms["address"] == sender).toList();
            setState(() {});
          },
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DropdownButton<int>(
                value: selectedMessageCount,
                items: [20, 50, 100, 150].map((count) {
                  return DropdownMenuItem(
                    value: count,
                    child: Text("$count messages"),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedMessageCount = value;
                      isLoading = true;
                    });
                    loadSms();
                  }
                },
              ),
              ToggleButtons(
                isSelected: [
                  selectedTimeRange == 5,
                  selectedTimeRange == 10,
                  selectedTimeRange == 15,
                ],
                onPressed: (index) {
                  setState(() {
                    selectedTimeRange = (index + 1) * 5;
                    isLoading = true;
                  });
                  loadSms();
                },
                children: const [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text("5 min"),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text("10 min"),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text("15 min"),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: isLoading
              ? const Center(child: CircularProgressIndicator())
              : smsList.isEmpty
              ? const Center(child: Text("No SMS messages found"))
              : AnimationList(
                  animationDirection: AnimationDirection.vertical,
                  duration: 500,
                  reBounceDepth: 20.0,
                  children: smsList.asMap().entries.map((entry) {
                    int index = entry.key;
                    var item = entry.value;
                    return SmsTile(sms: item, index: index);
                  }).toList(),
                ),
        ),
      ],
    );
  }
}
