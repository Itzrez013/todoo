import 'package:flutter/material.dart';
import 'core/storage/local_storage.dart';
import 'core/app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await LocalStorage.init();
  runApp(
    App()
  );
}