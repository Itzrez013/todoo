
import 'package:flutter/material.dart';
import '../../core/storage/local_storage.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final name = LocalStorage.userName ?? 'دوست من';

    return Scaffold(
      appBar: AppBar(
        title: const Text('تودو'),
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