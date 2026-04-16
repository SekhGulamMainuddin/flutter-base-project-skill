import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:starter_app/features/sample_feature/presentation/screens/sample_screen.dart';

final class AppRouter {
  AppRouter._internal() {
    router = GoRouter(
      initialLocation: SampleScreen.routeName,
      navigatorKey: parentNavigatorKey,
      routes: [
        GoRoute(
          path: SampleScreen.routeName,
          name: SampleScreen.routeName,
          builder: (context, state) => const SampleScreen(),
        ),
      ],
    );
  }

  static final AppRouter _instance = AppRouter._internal();

  static AppRouter get instance => _instance;

  static late final GoRouter router;

  static final parentNavigatorKey = GlobalKey<NavigatorState>();
}
