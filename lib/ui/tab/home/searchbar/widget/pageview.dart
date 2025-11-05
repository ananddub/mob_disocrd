import 'package:flutter/cupertino.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/widget/files.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/widget/links.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/widget/media.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/widget/people.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/widget/pins.dart';
import 'package:mob_disocrd/ui/tab/home/searchbar/widget/recent.dart';

class FriendSearchPageView extends StatelessWidget {
  const FriendSearchPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView(
      children: [
        FriendSearchRecentWidgit(),
        FriendSearchPeopleWidget(),
        FriendSearchMediaWidget(),
        FriendSearchPinsWidget(),
        FriendSearchLinksWidget(),
        FriendSearchFilesWidget(),
      ],
    );
  }
}
