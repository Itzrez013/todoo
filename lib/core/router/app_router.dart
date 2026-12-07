
import 'package:go_router/go_router.dart';

import '../../features/onboarding/screens.dart';
import '../../features/home/home_screen.dart';
import '../storage/local_storage.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: LocalStorage.onboardingCompleted
      ? '/home'
      : '/onboarding/1',

  routes: [
    GoRoute(
      path: '/onboarding/1',
      builder: (context, state) => const OnBoard1(),
    ),

    GoRoute(
      path: '/onboarding/2',
      builder: (context, state) => const OnBoard2(),
    ),

    GoRoute(
      path: '/onboarding/3',
      builder: (context, state) => const OnBoard3(),
    ),

    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
  ],
);