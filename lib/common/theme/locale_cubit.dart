import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein_structure/common/settings/settings_storage.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._settings, [Locale? overrideLocale])
      : super(overrideLocale ?? _settings.locale);

  final SettingsStorage _settings;

  void toggle() {
    final next =
        state.languageCode == 'ru' ? const Locale('en') : const Locale('ru');
    emit(next);
    _settings.setLocale(next);
  }

  void setLocale(Locale locale) {
    emit(locale);
    _settings.setLocale(locale);
  }
}
