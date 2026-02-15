import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

// State
class LocalizationState {
  final Locale locale;
  const LocalizationState(this.locale);
}

// Cubit
class LocalizationCubit extends Cubit<LocalizationState> {
  LocalizationCubit() : super(const LocalizationState(Locale('en'))) {
    _loadSavedLanguage();
  }

  static const String _prefsKey = 'selected_language';

  Future<void> _loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLang = prefs.getString(_prefsKey);
    if (savedLang != null) {
      emit(LocalizationState(Locale(savedLang)));
    }
  }

  Future<void> switchLanguage() async {
    final newLocale = state.locale.languageCode == 'en'
        ? const Locale('ar')
        : const Locale('en');

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, newLocale.languageCode);

    emit(LocalizationState(newLocale));
  }
}
