import 'package:flutter/material.dart';

import '../core/storage/local_storage.dart';

class ReusableAppBar extends StatelessWidget {
  const ReusableAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        ValueListenableBuilder<bool>(
          valueListenable: LocalStorage.darkModeNotifier,
          builder: (context, isDarkMode, child) {
            return IconButton(
              tooltip: isDarkMode ? 'روشن کردن حالت روز' : 'روشن کردن حالت شب',
              onPressed: () async {
                final saved = await LocalStorage.setDarkMode(!isDarkMode);
                if (!saved && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('ذخیره تنظیم حالت نمایش انجام نشد.'),
                    ),
                  );
                }
              },
              icon: Icon(isDarkMode ? Icons.nightlight_round : Icons.sunny),
              iconSize: 40,
            );
          },
        ),
        const Spacer(),
        Image.asset('assets/static_content/todoo-icon.png', height: 50),
        Text('تودو', style: Theme.of(context).textTheme.titleLarge),
      ],
    );
  }
}
