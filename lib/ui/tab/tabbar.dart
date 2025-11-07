import 'package:amicons/amicons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
// import 'package:mob_disocrd/data/socket/chat/chat.dart';
// import 'package:mob_disocrd/data/socket/user.dart';
import 'package:mob_disocrd/ui/tab/home/home.dart';
import 'package:mob_disocrd/ui/tab/notifcation/notification.dart';
import 'package:mob_disocrd/ui/tab/user/avtar.dart';
import 'package:mob_disocrd/ui/tab/you/you.dart';
import 'package:mob_disocrd/ui/widget/getStatus.dart';
import 'package:mob_disocrd/ui/widget/userProfileImage.dart';

class TabBarLayout extends ConsumerStatefulWidget {
  const TabBarLayout({super.key});

  @override
  _TabBarLayoutState createState() => _TabBarLayoutState();
}

class _TabBarLayoutState extends ConsumerState<TabBarLayout> {
  int _selectedIndex = 2;

  static final List<Widget> _pages = <Widget>[
    HomeScreen(),
    NotificationScreen(),
    YouScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void userId() async {
    final userId = await Tables.user.getMainUser().getSingleOrNull();
    try {
      // await UserSocket.init();
      // await MsgSocket.init();
    } catch (e) {
      debugPrint("socket error $e");
    }
    debugPrint("your id is ${userId?.id}");
  }

  @override
  Widget build(BuildContext context) {
    userId();

    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(1.0)),
        child: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Color(0xFF24252D),
              border: Border(
                top: BorderSide(
                  color: Colors.white24, // border color
                  width: 0.3, // border thickness
                ),
              ),
            ),
            child: ClipRect(
              child: BottomNavigationBar(
                selectedItemColor: DiscordTheme.white,
                backgroundColor: Color(0xFF18191F),
                type: BottomNavigationBarType.fixed,
                selectedFontSize: 10.sp,
                unselectedFontSize: 10.sp,
                items: <BottomNavigationBarItem>[
                  BottomNavigationBarItem(
                    icon: Icon(Amicons.vuesax_safe_home_fill, size: 22.sp),
                    label: 'Home',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Amicons.iconly_notification_fill, size: 22.sp),
                    label: 'Notification',
                  ),
                  BottomNavigationBarItem(
                    icon: SizedBox(
                      height: 30,
                      width: 30,
                      child: OverflowBox(
                        maxWidth: double.infinity,
                        maxHeight: double.infinity,
                        alignment: Alignment.center,
                        child: Transform.translate(
                          offset: Offset(0, 0), // move up
                          child: UserProfileImage(
                            width: 26,
                            height: 26,
                            size: 50,
                            borderSize: 0,
                            statusIconSize: 12,
                            status: "idle",
                          ),
                        ),
                      ),
                    ),
                    label: 'You',
                  ),
                ],
                currentIndex: _selectedIndex,
                onTap: _onItemTapped,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
