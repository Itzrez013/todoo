
import 'package:flutter/material.dart';
import '../../core/storage/local_storage.dart';
import '../appbar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final name = LocalStorage.userName ?? 'دوست من';
    final typography = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: ReusableAppBar()
      ),
      body: Center(
        child: Text(
          'سلام $name! خوش اومدی 👋',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}