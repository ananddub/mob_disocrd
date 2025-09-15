import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/ui/auth/login.dart';
import 'package:mob_disocrd/ui/auth/register.dart';
import 'package:mob_disocrd/ui/auth/splash.dart';
import 'package:mob_disocrd/ui/auth/welocome.dart';
import 'package:mob_disocrd/ui/tab/tabbar.dart';
import 'package:path/path.dart';

final go_router = GoRouter(
  initialLocation: AppRoute.tabbar,
  routes: [
    GoRoute(
      path: AppRoute.splash,
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: AppRoute.welcome,
      builder: (context, state) => WelocomeScreen(),
    ),
    GoRoute(path: AppRoute.login, builder: (context, state) => LoginScreen()),
    GoRoute(path: AppRoute.tabbar, builder: (context, state) => TabBarLayout()),
    GoRoute(
      path: AppRoute.register,
      builder: (context, state) => RegisterScreen(),
    ),
  ],
);
