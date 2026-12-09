import 'package:flutter/material.dart';

import 'router/app_router.dart';
import 'themes/app_theme.dart';
import 'storage/local_storage.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: LocalStorage.darkModeNotifier,
      builder: (context, isDarkMode, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,

          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,

          routerConfig: appRouter,
        );
      },
    );
  }
}
