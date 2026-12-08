
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'widgets.dart';
import '../../../core/storage/local_storage.dart';

class OnBoard1 extends StatelessWidget {
  const OnBoard1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: OnBoardingTemplate(
            gifName:
                'assets/static_content/bouncy-calendar-with-marked-day-and-pencil.gif',
            text: '!خوش اومدی\nبا تودو، می‌تونی کاراتو برنامه‌ریزی کنی',
            buttonText: 'بعدی',
            pageNumber: 1,
            onNext: () => context.go('/onboarding/2'),
          ),
        ),
      ),
    );
  }
}

class OnBoard2 extends StatelessWidget {
  const OnBoard2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: OnBoardingTemplate(
            gifName:
                'assets/static_content/bouncy-chat-with-a-support-operator-on-the-phone.gif',
            text: 'چند ساعت قبل کارت باخبر می‌شی',
            buttonText: 'بعدی',
            pageNumber: 2,
            onNext: () => context.go('/onboarding/3'),
          ),
        ),
      ),
    );
  }
}

class OnBoard3 extends StatefulWidget {
  const OnBoard3({super.key});

  @override
  State<OnBoard3> createState() => _OnBoard3State();
}

class _OnBoard3State extends State<OnBoard3> {
  final TextEditingController _nameController =
      TextEditingController();

  bool _isLoading = false;

  Future<void> _finishOnboarding() async {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Align(
          alignment: Alignment.centerRight, // or Alignment.bottomRight if you want it at the very bottom right
          child: Padding(
            padding: const EdgeInsets.only(left: 8.0), // optional spacing from the edge
            child: const Text('لطفاً اسمت رو وارد کن'),
          ),
        ),
        duration: const Duration(seconds: 4),
      ),
    );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    await LocalStorage.setUserName(name);
    await LocalStorage.setOnboardingCompleted(true);

    if (!mounted) return;

    context.go('/home');
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 60),

              Image.asset(
                'assets/static_content/bouncy-browser-window-with-no-internet-connection-sign-and-disconnected-plug-and-socket.gif',
                height: 250,
              ),

              const SizedBox(height: 24),

              Text(
                '!نیازی هم به اینترنت نداری',
                style: Theme.of(context)
                    .textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              Text(
                'برای شروع، اسمت رو بهم بگو',
                style: Theme.of(context).textTheme.bodyLarge,
              ),

              const SizedBox(height: 24),

              TextField(
                controller: _nameController,
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                decoration: const InputDecoration(
                  hintText: 'اسم تو چیه؟',
                ),
              ),

              const SizedBox(height: 32),

              ElevatedButton(
                onPressed:
                    _isLoading ? null : _finishOnboarding,
                child: _isLoading
                    ? const CircularProgressIndicator()
                    : const Text('شروع کنیم'),
              ),

              const SizedBox(height: 24),

              Text(
                '3/3',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}