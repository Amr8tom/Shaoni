part of 'theme_cubit.dart';

final class ThemeState extends Equatable {
  final bool isDark;

  const ThemeState({this.isDark = false});

  @override
  List<Object?> get props => [isDark];
}
