import 'package:get_it/get_it.dart';

import '../../features/theme/presentation/controller/theme_cubit.dart';

/// Service locator for the light / dark theme switch
class ThemeServiceLocator {
  static Future execute({required GetIt serviceLocator}) async {
    serviceLocator.registerSingleton<ThemeCubit>(
      ThemeCubit(serviceLocator()),
    );
  }
}
