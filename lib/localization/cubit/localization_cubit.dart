import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../change_language.dart';
import 'localization_state.dart';

class LocalizationCubit extends Cubit<LocalizationState> {
  LocalizationCubit() : super(LocalizationState.initial());

  Lang get currentLang => _currentLang;
  Locale get currentLangLocal => Locale(_currentLang.name);
  Lang _currentLang = Lang.en;

  void getCurrentLang(BuildContext context) {
    _currentLang = TLang.getCurrentLocale(context);
    emit(LocalizationState.getCurrent());
  }

  void toArLang(BuildContext context) {
    _currentLang = Lang.ar;
    TLang.ar(context);
    emit(LocalizationState.toAr());
  }

  void toEnLang(BuildContext context) {
    _currentLang = Lang.en;
    TLang.en(context);
    emit(LocalizationState.toEn());
  }

  void toggleLang(BuildContext context, {Lang? lang}) {
    if (lang == Lang.ar) {
      toArLang(context);
      return;
    }
    if (lang == Lang.en) {
      toEnLang(context);
      return;
    }
  }

  void switchLang(BuildContext context) {
    if (kDebugMode) {
      print(" context.locale.countryCode ${context.locale.countryCode} ");
    }
    _currentLang = Lang.values.firstWhere(
      (element) => element.name == context.locale.languageCode,
    );
    if (_currentLang != Lang.ar) {
      toArLang(context);
      return;
    }
    if (_currentLang != Lang.en) {
      toEnLang(context);
      return;
    }
  }
}
