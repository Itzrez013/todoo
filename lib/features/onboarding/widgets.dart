
import 'package:flutter/material.dart';

class OnBoardingTemplate extends StatelessWidget {
  final String gifName;
  final String text;
  final String buttonText;
  final VoidCallback onNext;
  final int pageNumber;

  const OnBoardingTemplate({
    super.key,
    required this.gifName,
    required this.text,
    required this.buttonText,
    required this.onNext,
    required this.pageNumber,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final typography = Theme.of(context).textTheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          gifName,
          height: 300,
        ),

        const SizedBox(height: 32),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            text,
            style: typography.headlineMedium,
            textAlign: TextAlign.center,
          ),
        ),

        const SizedBox(height: 80),

        TextButton(
          onPressed: onNext,
          style: TextButton.styleFrom(
            foregroundColor: colors.onPrimary,
            backgroundColor: colors.primary,
            padding: const EdgeInsets.symmetric(
              horizontal: 35,
              vertical: 18,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          child: Text(
            buttonText,
            style: typography.labelLarge?.copyWith(
              color: colors.onPrimary,
            ),
          ),
        ),

        const SizedBox(height: 20),

        Text(
          '$pageNumber/3',
          style: typography.titleMedium,
        ),
      ],
    );
  }
}