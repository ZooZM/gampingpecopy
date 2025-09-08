part of 'search_screen_cubit.dart';

@immutable
sealed class SearchScreenState {}
 class SearchScreenInitial extends SearchScreenState {}


///search


class LoadingSearchingSuggestion      extends SearchScreenState{}
class SearchingSuggestionLoadedState      extends SearchScreenState{}
class SelectedSuggestionState      extends SearchScreenState{
  final ComplaintBankAccount item;
  SelectedSuggestionState(this.item);
}

class SendSuccessState extends SearchScreenState {

  SendSuccessState( );
}
class SuggestionLoaded extends SearchScreenState {
  // final   data;
  SuggestionLoaded( );
}


class SearchingSuggestionErrorState      extends SearchScreenState{
  final String error;
  SearchingSuggestionErrorState(this.error);
}
