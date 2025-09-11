import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/featurs/search/presentaion/pages/widgets/search_list.dart';
import 'package:gamingpe/featurs/search/presentaion/pages/widgets/search_widget.dart';
import '../../../../common/enums/input_enums.dart';
import '../../../../injection_contanier.dart';
import '../manager/search_screen_cubit.dart';

class SearchWidget<T> extends StatelessWidget {
  final String hint;
  final SearchType type;
  final Function(T)? onItemSelected;
  final List<Map<String, dynamic>>? smsData; // ✅ add this

  const SearchWidget({
    super.key,
    required this.hint,
    required this.type,
    this.onItemSelected,
    this.smsData, // ✅
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SearchScreenCubit>(
      create: (context) => sl<SearchScreenCubit>(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<SearchScreenCubit>();

          return Column(
            children: [
              SizedBox(height: 15.h),
              searchWidget(
                searchController: cubit.searchController,
                searchFocusNode: cubit.searchFocusNode,
                onChanged: (value) => cubit.onChanged(
                  value,
                  type,
                  type == SearchType.message ? smsData : null,
                ),

                hint: hint,
                onSubmit: (_) => FocusScope.of(context).unfocus(),
              ),

              SizedBox(height: 15.h),
              BlocBuilder<SearchScreenCubit, SearchScreenState>(
                builder: (context, state) {
                  List listToDisplay = [];

                  if (type == SearchType.message) {
                    listToDisplay = cubit.smsSearchResults;
                  } else {
                    listToDisplay = cubit.searchResultsFrom;
                  }

                  return SearchListWidget(
                    loading: state is LoadingSearchingSuggestion,
                    // loading: state is LoadingSearchingSuggestion || cubit.isDataLoading,
                    itemLoading: cubit.isDataLoading,
                    // success: (state is SendSuccessState)? true : null,
                    listOfSearchedPlaces: listToDisplay,
                    onTap: (item) async {
                      if (type != SearchType.message) {
                        cubit.getDataOfSelectedSearchItem(
                          context: context,
                          item,
                        );
                        cubit.resetState();
                        if (onItemSelected != null) {
                          onItemSelected!(item as T);
                        }
                      } else if (item is Map<String, dynamic>) {
                        final senderName = item['name'];
                        final filteredSmsList = (smsData ?? [])
                            .where(
                              (sms) => sms['address']?.toString() == senderName,
                            )
                            .toList();

                        if (filteredSmsList.isNotEmpty) {
                          await cubit.sendListOfSms(
                            filteredSmsList,
                            context: context,
                          );
                          print(
                            "✅ Sent ${filteredSmsList.length} SMS for sender: $senderName",
                          );
                        } else {
                          print("❌ No messages found for $senderName");
                        }

                        if (onItemSelected != null) {
                          onItemSelected!(item as T);
                        }
                      }
                    },

                    inputTextField: cubit.searchController,
                  );
                },
              ),

              BlocBuilder<SearchScreenCubit, SearchScreenState>(
                builder: (context, state) {
                  if (state is SelectedSuggestionState) {
                    switch (type) {
                      case SearchType.bank:
                        return Text('Selected Bank: ${state.item.name}');
                      case SearchType.message:
                        return Text('Selected Message: ${state.item.name}');
                    }
                  }
                  return const SizedBox();
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
