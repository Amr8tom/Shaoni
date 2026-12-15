import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/local_storage/local_storage.dart';

part 'theme_state.dart';

/// Light / dark (black) theme switch, saved in local storage.
class ThemeCubit extends Cubit<ThemeState> {
  final LocalStorage _storage;

  ThemeCubit(this._storage) : super(ThemeState(isDark: _storage.isDarkMode));

  Future<void> setDark(bool isDark) async {
    if (isDark == state.isDark) return;
    emit(ThemeState(isDark: isDark));
    await _storage.cacheIsDarkMode(isDarkMode: isDark);
  }

  Future<void> toggle() => setDark(!state.isDark);
}
