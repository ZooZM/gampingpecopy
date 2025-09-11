import 'package:equatable/equatable.dart';

import '../data/model/craete_bank_acc_req.dart';

/// Base state for AddBankAccCubit
abstract class AddBankAccState extends Equatable {
  final Map<String, bool>? paymentMethods;
  // final List<String> ?teams;
  final int selectedRange;

  const AddBankAccState({
    this.paymentMethods,
    // this.teams,
    this.selectedRange = 0,
  });

  AddBankAccState copyWith({
    Map<String, bool>? paymentMethods,
    List<String>? teams,
    int? selectedRange,
  }) {
    return AddBankAccInitial(
      paymentMethods: paymentMethods ?? this.paymentMethods,

      selectedRange: selectedRange ?? this.selectedRange,
    );
  }

  @override
  List<Object> get props => [paymentMethods ?? [], selectedRange];
}

/// Initial state
class AddBankAccInitial extends AddBankAccState {
  const AddBankAccInitial({
    required super.paymentMethods,
    // required super.teams,
    super.selectedRange = 0,
  });
}

/// Loading state
class AddBankAccLoading extends AddBankAccState {
  const AddBankAccLoading({
    super.paymentMethods,
    List<String>? teams,
    super.selectedRange,
  });
}

/// State when data is successfully loaded
class AddBankAccLoaded extends AddBankAccState {
  final List<Map<String, String>> rows;

  const AddBankAccLoaded({
    required this.rows,
    // required super.teams,
    super.selectedRange = 0,
  });

  @override
  List<Object> get props => [...super.props, rows];
}

/// State for submission in progress
class AddBankAccSubmitting extends AddBankAccState {
  const AddBankAccSubmitting({
    required super.paymentMethods,
    // required super.teams,
    super.selectedRange = 0,
  });
}

/// State when submission is complete
class AddBankAccSubmitted extends AddBankAccState {
  const AddBankAccSubmitted({
    required super.paymentMethods,
    // required super.teams,
    super.selectedRange = 0,
  });
}

/// State for initial creation
class CreateBankAccInitial extends AddBankAccState {
  const CreateBankAccInitial({
    Map<String, bool> super.paymentMethods = const {
      "IMPS": false,
      "UPI": false,
      "QR": false,
    },
    List<String> teams = const [],
    super.selectedRange,
  });

  @override
  AddBankAccState copyWith({
    Map<String, bool>? paymentMethods,
    List<String>? teams,
    int? selectedRange,
  }) {
    return CreateBankAccInitial(
      paymentMethods: paymentMethods ?? this.paymentMethods!,
      // teams: teams ?? this.teams!,
      selectedRange: selectedRange ?? this.selectedRange,
    );
  }
}

/// State for loading during account creation
class CreateBankAccountLoading extends AddBankAccState {
  final bool isLoading;

  const CreateBankAccountLoading({required this.isLoading}) : super();
}

/// State when account creation is successful
class CreateAccountLoaded extends AddBankAccState {
  final dynamic data;

  CreateAccountLoaded(this.data)
    : super(
        paymentMethods: {"IMPS": false, "UPI": false, "QR": false},
        // teams: [],
        selectedRange: 0,
      );

  @override
  List<Object> get props => [data];
}

/// State when account creation fails
class CreateAccountError extends AddBankAccState {
  final String message;

  const CreateAccountError(this.message) : super();

  @override
  List<Object> get props => [message];
}

class AddBankAccUpdated extends AddBankAccState {
  final List<Map<String, String>> rows;
  const AddBankAccUpdated(this.rows);
}

// emit(CreateAnAgentLoaded());

class CreateAnAgentLoaded extends AddBankAccState {
  final dynamic data;

  const CreateAnAgentLoaded(this.data);
}

class CreateAnAgentLoading extends AddBankAccState {
  const CreateAnAgentLoading({
    required super.paymentMethods,
    // required super.teams,
    required super.selectedRange,
  });
}

class CreateAnAgentError extends AddBankAccState {
  const CreateAnAgentError({
    required super.paymentMethods,

    required super.selectedRange,
  });
}

class AddBankAccWithKeyValuesN extends AddBankAccState {
  final List<KeyValue> keyValueList;
  const AddBankAccWithKeyValuesN({
    super.paymentMethods,
    super.selectedRange,
    required this.keyValueList,
  });
}

class AddBankAccWithKeyValues extends AddBankAccState {
  final List<KeyValue> keyValueList;

  const AddBankAccWithKeyValues({
    super.paymentMethods,
    List<String>? teams,
    super.selectedRange,
    this.keyValueList = const [],
  });

  @override
  AddBankAccWithKeyValues copyWith({
    Map<String, bool>? paymentMethods,
    List<String>? teams,
    int? selectedRange,
    List<KeyValue>? keyValueList,
  }) {
    return AddBankAccWithKeyValues(
      paymentMethods: paymentMethods ?? this.paymentMethods,
      // teams: teams ?? this.teams,
      selectedRange: selectedRange ?? this.selectedRange,
      keyValueList: keyValueList ?? this.keyValueList,
    );
  }

  @override
  List<Object> get props => super.props + [keyValueList];
}

class CheckQrState extends AddBankAccState {
  const CheckQrState();
}

class InitialStateClass extends AddBankAccState {
  const InitialStateClass();
}
