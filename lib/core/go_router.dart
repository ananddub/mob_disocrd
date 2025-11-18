import 'package:go_router/go_router.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/ui/auth/login.dart';
import 'package:mob_disocrd/ui/auth/register.dart';
import 'package:mob_disocrd/ui/auth/splash.dart';
import 'package:mob_disocrd/ui/auth/welocome.dart';
import 'package:mob_disocrd/ui/call/call.dart';
import 'package:mob_disocrd/ui/server/about_server_screen.dart';
import 'package:mob_disocrd/ui/server/create_server_screen.dart';
import 'package:mob_disocrd/ui/server/finalize_server_screen.dart';
import 'package:mob_disocrd/ui/tab/chat/chat.dart';
import 'package:mob_disocrd/ui/tab/home/addfreind/addfreind.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/searchbar.dart';
import 'package:mob_disocrd/ui/tab/tabbar.dart';
import 'package:mob_disocrd/ui/tab/you/friend/freind.dart';
import 'package:mob_disocrd/ui/tab/you/friend/request/freind_request.dart';

final go_router = GoRouter(
  initialLocation: AppRoute.splash,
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
    GoRoute(
      path: AppRoute.chat,
      builder: (context, state) {
        final UserData user = state.extra as UserData;
        return ChatScreen(user: user);
      },
    ),
    GoRoute(
      path: AppRoute.createServer,
      builder: (context, state) => const CreateServerScreen(),
    ),
    GoRoute(
      path: AppRoute.createMyOwn,
      builder: (context, state) => const AboutServerScreen(),
    ),
    GoRoute(
      path: AppRoute.serverSetup,
      builder: (context, state) => const FinalizeServerScreen(),
    ),
    GoRoute(
      path: AppRoute.addFriends,
      builder: (context, state) => const AddFriendScreen(),
    ),
    GoRoute(
      path: AppRoute.searchFreind,
      builder: (context, state) => FreindSearchBar(),
    ),
    GoRoute(path: AppRoute.friends, builder: (context, state) => FreindsYou()),
    GoRoute(
      path: AppRoute.requestFreind,
      builder: (context, state) => FriendRequestScreen(),
    ),
    GoRoute(path: AppRoute.call, builder: (context, state) => CallScreen()),
  ],
);
