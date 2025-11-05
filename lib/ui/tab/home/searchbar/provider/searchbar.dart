import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum FriendFilterType {
  From("From a specific user"),
  Mention("Mention someone"),
  Has("Has specefic data"),
  In("In a specific DM"),
  Send("Sent on a date"),
  Before("Before a date"),
  After("After a date");

  final String value;
  const FriendFilterType(this.value);
}

class FreindSerachBarState {
  final serearchText = TextEditingController();
  final filterType = ValueNotifier<FriendFilterType?>(null);
  final pageController = PageController();
  final Ref _ref;
  FreindSerachBarState(this._ref) {
    _ref.onDispose(() {
      dispose();
    });
  }

  Stream<void> getRecent({query = ""}) {
    return Stream.value(null);
  }

  Stream<void> getMedia({query = ""}) {
    return Stream.value(null);
  }

  Stream<void> getFiles({query = ""}) {
    return Stream.value(null);
  }

  void dispose() {
    serearchText.dispose();
    filterType.dispose();
    pageController.dispose();
  }
}
