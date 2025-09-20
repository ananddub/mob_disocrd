import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/core/app_icons.dart';
import 'package:mob_disocrd/ui/tab/home/home.dart';
import 'package:mob_disocrd/ui/tab/notifcation/notification.dart';
import 'package:mob_disocrd/ui/tab/user/avtar.dart';
import 'package:mob_disocrd/ui/tab/you/you.dart';

class TabBarLayout extends ConsumerStatefulWidget {
  @override
  _TabBarLayoutState createState() => _TabBarLayoutState();
}

class _TabBarLayoutState extends ConsumerState<TabBarLayout> {
  int _selectedIndex = 0;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        child: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
          ),
          child: BottomNavigationBar(
            selectedItemColor: Colors.white,
            selectedFontSize: 10.sp,
            unselectedFontSize: 10.sp,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Image.asset(
                  AppIcons.home,
                  width: 18.w,
                  height: 19.h,
                  color: _selectedIndex == 0 ? Colors.white : Colors.grey,
                ),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.notifications, size: 22.sp),
                label: 'Notification',
              ),
              BottomNavigationBarItem(
                icon: Container(
                  width: 26.w,
                  height: 26.h,
                  child: Stack(
                    children: [
                      UserImage(),
                      Container(
                        decoration: BoxDecoration(
                          color: _selectedIndex == 2
                              ? Colors.transparent
                              : Colors.black38,
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                      ),
                    ],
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
    );
  }
}
