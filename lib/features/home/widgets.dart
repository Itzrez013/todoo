import 'package:flutter/material.dart';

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
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: color.withOpacity(0.25),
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



class reusableActivities extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return                           Padding(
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
                          
                                // Date and time
                                Expanded(
                                  flex: 2,
                                  child: InfoItem(
                                    icon: Icons.schedule_rounded,
                                    label: 'زمان',
                                    value: '09/14 - 9:15',
                                    color: Theme.of(context).colorScheme.tertiary,
                                  ),
                                ),
                          
                                const SizedBox(width: 8),
                          
                                // Activity title
                                Expanded(
                                  flex: 3,
                                  child: InfoItem(
                                    icon: Icons.task_alt_rounded,
                                    label: 'فعالیت',
                                    value: 'رفتن سر کلاس',
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                                // Notification status
                              ],
                            ),
                          );
  }
}