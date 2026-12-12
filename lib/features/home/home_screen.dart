
import 'package:flutter/material.dart';
import 'package:liquid_glassy_container/liquid_glassy_container.dart';
import '../../core/storage/local_storage.dart';
import '../appbar.dart';
import './widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorsScheme = Theme.of(context).colorScheme;
    final typography = Theme.of(context).textTheme;
    bool dark_mode = LocalStorage.darkMode;
    List<Color> colors = dark_mode ? [colorsScheme.onPrimary,colorsScheme.primary] : [colorsScheme.onPrimary,colorsScheme.primary];

    return Scaffold(
      backgroundColor: colorsScheme.surface,
      appBar: AppBar(
        title: ReusableAppBar()
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.fromLTRB(20, 20, 20, 0),
                    height: 300,
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: colorsScheme.primary,gradient: LinearGradient(colors: colors,begin: Alignment.topCenter,end: Alignment.bottomRight,tileMode: dark_mode ? TileMode.clamp : TileMode.mirror),boxShadow: [BoxShadow(color: dark_mode ? Colors.white.withValues(alpha: 0.11) : Colors.black.withValues(alpha: 0.4),offset: const Offset(0, 10),blurRadius: 10,spreadRadius: 2)]),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        spacing: 10,
                        children: [
                          Text('کار های بعدی',style: Theme.of(context).textTheme.titleLarge,),
                          reusableActivities(),
                          reusableActivities(),
                          reusableActivities(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            )
        ],
      )
    );
  }
}