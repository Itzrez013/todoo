import 'package:flutter/material.dart';
import 'package:todoo/features/onboarding/screens.dart';
import 'core/themes/app_theme.dart';
import 'core/storage/local_storage.dart';
import 'core/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await LocalStorage.init();
  runApp(
    App()
  );
}