import 'dart:async';
import 'dart:developer';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../common/enums/input_enums.dart';
import '../../../../helper/sms/sms_services.dart';
import '../../../../widgeta/contex.dart';
import '../../../complaint/data/model/complaint_bank_acc_model.dart';
import '../../domain/use_cases/use_case.dart';

part 'search_screen_state.dart';

class SearchScreenCubit extends Cubit<SearchScreenState> {
  //selectedItem
  final SearchScreenUseCase _screenUseCase;
  // final SendSmsService sendSmsService;

  SearchScreenCubit(
    this._screenUseCase,
    // this .sendSmsService
  ) : super(SearchScreenInitial());

  @override
  close() async {
    searchController.clear();
    searchResultsFrom = [];
    super.close();
  }

  void resetState() {
    searchController.clear();
    searchResultsFrom = [];
    // selectedItem = null;
    // emit(SearchScreenInitial());
  }

  dispose() {
    // searchController.dispose();
    // searchFocusNode.dispose();
    // super.close();
  }
  List<ComplaintBankAccount> searchResultsFrom = <ComplaintBankAccount>[];
  bool isDataLoading = false;

  searchAboutAnItem(String searchTerm) async {
    isDataLoading = true;
    emit(LoadingSearchingSuggestion());

    var result = await _screenUseCase(searchTerm);
    result.whenOrNull(
      success: (data) {
        searchResultsFrom = data ?? [];
      },
      error: (error, sresult) {
        emit(SearchingSuggestionErrorState(error.toString()));
      },
    );
    emit(SearchingSuggestionLoadedState());
    isDataLoading = false;
    return searchResultsFrom;
  }

  ///get one
  TextEditingController searchController = TextEditingController();
  FocusNode searchFocusNode = FocusNode();

  ComplaintBankAccount? selectedItem;
  getDataOfSelectedSearchItem(ComplaintBankAccount item, {context}) async {
    FocusScope.of(context).unfocus();
    searchController.text = item.name.toString();
    // searchResultsFrom = [];
    selectedItem = item;
    log('The Selected Bank id is ${selectedItem?.id}');
    emit(SelectedSuggestionState(item));
  }

  ///for delay the search on change func

  Timer? _debounce;
  debounceFunction(Function() action) {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      action();
    });
  }

  List<Map<String, dynamic>> fullSmsList = [];
  List<Map<String, dynamic>> smsSearchResults = [];
  bool isSmsLoaded = false;

  // Future<void> sendListOfSms(List<Map<String, dynamic>> smsList) async {
  //   if (smsList.isEmpty) {
  //     print('❌ No SMS to send.');
  //     emit(SearchingSuggestionErrorState('No SMS to send'));
  //     return;
  //   }
  //
  //   isDataLoading = true;
  //   emit(LoadingSearchingSuggestion());
  //
  //   try {
  //     print('📤 Sending list of SMS (${smsList.length})');
  //     await sendSmsService.sendListOfSms(smsList); // Make sure `smsService` is accessible
  //     print('✅ SMS sent successfully');
  //     emit(SendSuccessState()); // or a success state if you have one
  //   } catch (e, stacktrace) {
  //     print('❌ Failed to send SMS: $e');
  //     print(stacktrace);
  //     emit(SearchingSuggestionErrorState('Failed to send SMS'));
  //   } finally {
  //     isDataLoading = false;
  //     emit(SendSuccessState()); // or a success state if you have one
  //   }
  // }

  Future<void> sendListOfSms(
    List<Map<String, dynamic>> smsList, {
    required context,
  }) async {
    if (smsList.isEmpty) {
      print('❌ No SMS to send.');
      emit(SearchingSuggestionErrorState('No SMS to send'));
      return;
    }

    isDataLoading = true;
    emit(LoadingSearchingSuggestion());

    try {
      print('📤 Sending list of SMS (${smsList.length})');
      // await sendSmsService.sendListOfSms(smsList);
      print('✅ SMS sent successfully');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            ' Messages sent successfully ✅',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
      emit(SendSuccessState()); // or a success state if you have one
    } catch (e, stacktrace) {
      print('❌ Failed to send SMS: $e');
      print(stacktrace);
      emit(SearchingSuggestionErrorState('Failed to send SMS'));
    } finally {
      isDataLoading = false;
      emit(SendSuccessState());
    }
  }

  void onChanged(
    String value,
    SearchType type,
    List<Map<String, dynamic>>? smsList,
  ) async {
    isDataLoading = true;
    emit(LoadingSearchingSuggestion());

    await debounceFunction(() async {
      print('onChanged: $value');

      if (value.isEmpty) {
        searchResultsFrom = [];
        smsSearchResults = [];
        FocusScope.of(ConText.context!).unfocus();
        isDataLoading = false;
        emit(SearchingSuggestionLoadedState());
        return;
      }

      if (type == SearchType.message) {
        // ✅ Only fetch once
        if (!isSmsLoaded) {
          try {
            // fullSmsList = await sendSmsService.fetchSMSList(numberOfMessages: 1000);
            // fullSmsList = await sendSmsService.fetchSMSList(numberOfMessages: 600);
            isSmsLoaded = true;
            print("✅ Fetched ${fullSmsList.length} SMS");
          } catch (e) {
            print("❌ Error fetching SMS: $e");
            isDataLoading = false;
            emit(SearchingSuggestionLoadedState());
            return;
          }
        }

        searchSmsSenders(value, fullSmsList);
      } else {
        await searchAboutAnItem(value);
      }

      isDataLoading = false;
      emit(SearchingSuggestionLoadedState());
    });
  }

  void searchSmsSenders(String query, List<Map<String, dynamic>> smsList) {
    isDataLoading = true;
    emit(LoadingSearchingSuggestion());

    final lowerQuery = query.toLowerCase();
    final Map<String, int> senderCounts = {};

    for (var sms in smsList) {
      final sender = sms["address"]?.toString() ?? "Unknown";
      if (sender.toLowerCase().contains(lowerQuery)) {
        senderCounts[sender] = (senderCounts[sender] ?? 0) + 1;
      }
    }
    smsSearchResults = senderCounts.entries
        .map(
          (entry) => {
            "name": entry.key,
            "count": entry.value, // ✅ this is what you need
          },
        )
        .toList();

    print('Matched Senders: $smsSearchResults');

    isDataLoading = false;
    emit(SuggestionLoaded());
  }
}
