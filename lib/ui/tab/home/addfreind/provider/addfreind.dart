

import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final addFreindProvider = Provider.autoDispose<AddFreindState>((ref) {
  return AddFreindState(ref);
});

class AddFreindState {
  final freindcontroller = TextEditingController();
  final Ref _ref;
  AddFreindState(this._ref) {
    _ref.onDispose(() {
      dispose();
    });
  }
  final freindInputFormatter = [
    FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9#]')),
  ];
  Future<void> sendFreindRequest() async {
    final freindText = freindcontroller.text;

  }

  Future<void> dispose() async {
    freindcontroller.dispose();
  }
}