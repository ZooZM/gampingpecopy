import 'package:equatable/equatable.dart';

enum LocalizationStatus { initial, getCurrent, toAr, toEn }

class LocalizationState extends Equatable {
  final LocalizationStatus status;

  const LocalizationState(this.status);

  @override
  List<Object> get props => [status];

  factory LocalizationState.initial() =>
      const LocalizationState(LocalizationStatus.initial);

  factory LocalizationState.getCurrent() =>
      const LocalizationState(LocalizationStatus.getCurrent);

  factory LocalizationState.toAr() =>
      const LocalizationState(LocalizationStatus.toAr);

  factory LocalizationState.toEn() =>
      const LocalizationState(LocalizationStatus.toEn);
}
