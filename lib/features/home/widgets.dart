import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:todoo/features/home/models.dart';
import 'package:todoo/core/storage/local_storage.dart';

class InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const InfoItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final typography = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: color.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 15, color: color),
              const SizedBox(width: 4),
              Text(
                label,
                style: typography.labelSmall?.copyWith(
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: typography.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class ReusableActivities extends StatelessWidget {
  const ReusableActivities({super.key});

  @override
  Widget build(BuildContext context) {
    final colorsScheme = Theme.of(context).colorScheme;
    final typography = Theme.of(context).textTheme;
    final bool darkMode = Theme.of(context).brightness == Brightness.dark;

    // در حالت روشن: سفید شیشه‌ای | در حالت تیره: مشکی شیشه‌ای
    final Color glassFillColor = darkMode
        ? Colors.black.withValues(alpha: 0.35)
        : Colors.white.withValues(alpha: 0.55);

    final Color glassBorderColor = darkMode
        ? Colors.white.withValues(alpha: 0.18)
        : Colors.white.withValues(alpha: 0.75);

    final Color textColor = darkMode ? Colors.white : Colors.black87;

    return FutureBuilder<List<Activity>>(
      future: LocalStorage.loadActivities(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 200,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final activities = snapshot.data ?? <Activity>[];

        if (activities.isNotEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: InfoItem(
                    icon: Icons.notifications_active_rounded,
                    label: 'یادآوری',
                    value: 'روشن',
                    color: Colors.green.shade400,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: InfoItem(
                    icon: Icons.schedule_rounded,
                    label: 'زمان',
                    value: '09/14 - 9:15',
                    color: colorsScheme.tertiary,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 3,
                  child: InfoItem(
                    icon: Icons.task_alt_rounded,
                    label: 'فعالیت',
                    value: 'رفتن سر کلاس',
                    color: colorsScheme.primary,
                  ),
                ),
              ],
            ),
          );
        }

        return Container(
          margin: const EdgeInsets.fromLTRB(20, 20, 20, 10),
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: darkMode
                    ? Colors.black.withValues(alpha: 0.35)
                    : Colors.black.withValues(alpha: 0.08),
                offset: const Offset(0, 10),
                blurRadius: 20,
                spreadRadius: 1,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: glassFillColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: glassBorderColor,
                    width: 1.2,
                  ),
                ),
                child: Column(
                  spacing: 20,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'هنوز کاری اضافه نکردی! (ولی الان می‌کنی)',
                      textDirection: TextDirection.rtl,
                      style: typography.titleLarge?.copyWith(
                        color: textColor,
                      ),
                    ),
Stack(
  alignment: Alignment.center,
  children: [
    Transform.translate(
      offset: const Offset(4, 6),
      child: Container(
        width: 80,
        height: 70,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFB5A0).withValues(alpha: 0.1),
              blurRadius: 18,
              spreadRadius: 1,
            ),
            BoxShadow(
              color: const Color(0xFFFFB5A0).withValues(alpha: 0.1),
              offset: const Offset(-6, -3),
              blurRadius: 14,
              spreadRadius: -1,
            ),
          ],
        ),
      ),
    ),

    Transform.translate(
      offset: const Offset(-3, 4),
      child: Container(
        width: 142,
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFB5A0).withValues(alpha: 0.40),
              blurRadius: 22,
              spreadRadius: 2,
            ),
          ],
        ),
      ),
    ),

    // دکمه اصلی
    ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: const Text('ساخت کار'),
    ),
  ],
)
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}