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



class reusableActivities extends StatelessWidget {
  const reusableActivities({super.key});


  @override
  Widget build(BuildContext context) {
    final colorsScheme = Theme.of(context).colorScheme;
    final typography = Theme.of(context).textTheme;
    bool darkMode = LocalStorage.darkMode;
    List<Color> colors = darkMode ? [Theme.of(context).primaryColorLight] : [Theme.of(context).primaryColorDark];
    return FutureBuilder<List<Activity>>(
      future: LocalStorage.loadActivities(),
      builder: (context, snapshot) {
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
                              ],
                            ),
                          );
        }
                    return  Container(
                      margin: EdgeInsets.fromLTRB(20, 20, 20, 10),
                      height: 200,
                      width: 400,
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: colorsScheme.primary,gradient: LinearGradient(colors: colors,begin: Alignment.topCenter,end: Alignment.bottomRight,tileMode: darkMode ? TileMode.clamp : TileMode.mirror),boxShadow: [BoxShadow(color: darkMode ? Colors.white.withValues(alpha: 0.11) : Colors.black.withValues(alpha: 0.4),offset: const Offset(0, 10),blurRadius: 10,spreadRadius: 2)]),
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          spacing: 10,
                          children: [
                            Text('!هنوز کاری اضافه نکردی',style: Theme.of(context).textTheme.titleLarge,),
                          ],
                        ),
                      ),
                    );
      },
    );
  }
}