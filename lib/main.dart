import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/core/go_router.dart';
import 'package:mob_disocrd/data/repository/local/dbhelper.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';
import 'package:mob_disocrd/ui/test/temp.dart';
import 'package:mob_disocrd/ui/test/test.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper().database;
  await Tables().init();

  runApp(ProviderScope(child: const tMyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: DiscordTheme.lightTheme,
          darkTheme: DiscordTheme.darkTheme,
          themeMode: ThemeMode.dark,
          routerConfig: go_router,
        );
      },
    );
  }
}

class tMyApp extends StatelessWidget {
  const tMyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: DiscordTheme.darkTheme,
          darkTheme: DiscordTheme.darkTheme,
          themeMode: ThemeMode.dark,
          home: CounterWidget(),
        );
      },
    );
  }
}
