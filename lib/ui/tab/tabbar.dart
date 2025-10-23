import 'package:amicons/amicons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mob_disocrd/data/repo/service.dart';
import 'package:mob_disocrd/data/socket/chat.dart';
import 'package:mob_disocrd/data/socket/socket.dart';
import 'package:mob_disocrd/data/socket/user.dart';
import 'package:mob_disocrd/ui/tab/home/home.dart';
import 'package:mob_disocrd/ui/tab/notifcation/notification.dart';
import 'package:mob_disocrd/ui/tab/user/avtar.dart';
import 'package:mob_disocrd/ui/tab/you/you.dart';

class TabBarLayout extends ConsumerStatefulWidget {
  const TabBarLayout({super.key});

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
  void userId()async {
    final userId = await Services.user.getMainUser().getSingleOrNull();
    try{

    
    await UserSocket.init();
    await MsgSocket.init();
    }catch(e){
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
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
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
                icon: Icon(Amicons.iconly_home_fill, size: 22.sp),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.notifications, size: 22.sp),
                label: 'Notification',
              ),
              BottomNavigationBarItem(
                icon: SizedBox(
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
