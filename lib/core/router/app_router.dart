
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/onboarding/screens.dart';
import '../../features/home/home_screen.dart';
import '../storage/local_storage.dart';


CustomTransitionPage<void> slideTransition(
  GoRouterState state,
  Widget child,
) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(1.0, 0.0);
      const end = Offset.zero;
      const curve = Curves.easeInOut;

      final tween = Tween(
        begin: begin,
        end: end,
      ).chain(CurveTween(curve: curve));

      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    },
  );
}


final GoRouter appRouter = GoRouter(
  initialLocation: LocalStorage.onboardingCompleted
      ? '/home'
      : '/onboarding/1',

  routes: [
    GoRoute(
      path: '/onboarding/1',
      pageBuilder: (context, state) =>
          slideTransition(state, const OnBoard1()),
    ),

    GoRoute(
      path: '/onboarding/2',
      pageBuilder: (context, state) =>
          slideTransition(state, const OnBoard2()),
    ),

    GoRoute(
      path: '/onboarding/3',
      pageBuilder: (context, state) =>
          slideTransition(state, const OnBoard3()),
    ),

    GoRoute(
      path: '/home',
      pageBuilder: (context, state) =>
          slideTransition(state, const HomeScreen()),
    ),
  ],
);