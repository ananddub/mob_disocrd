import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mob_disocrd/data/models/channel/channel.dart';
import 'package:mob_disocrd/data/models/message/message.dart';
import 'package:mob_disocrd/data/models/text_channel/text_channel.dart';
import 'package:mob_disocrd/data/models/text_group/text_group.dart';
import 'package:mob_disocrd/data/repository/local/test_group.dart';
import 'package:mob_disocrd/data/service/service.dart';
import 'package:mob_disocrd/data/service/text_channel_service.dart';
import 'package:mob_disocrd/ui/tab/home/widget/sidebar.dart';

final serverProvider = StreamProvider<List<Channel>>((ref) async* {
  try {
    await for (final channels in Services.channel.getAllChannels()) {
      yield channels;
    }
  } catch (e) {
    debugPrint("error in server provider $e");
    yield [];
  }
});

Stream<List<TextGroup>> getGroup(WidgetRef ref) async* {
  try {
    final actchannel = ref.read(activeChannel);
    await for (final textGroup in Services.textGroup.getTextGroupById(
      actchannel!.id,
    )) {
      if (textGroup != null) {
        yield [textGroup];
      } else {
        yield [];
      }
    }
  } catch (e) {
    debugPrint("error in topics provider $e");
    yield [];
  }
}

Stream<List<TextChannel>> getTextChannel(id) async* {
  try {
    await for (final textChannel in Services.textChannel.getTextChannelById(
      id,
    )) {
      if (textChannel != null) {
        yield [textChannel];
      } else {
        yield [];
      }
    }
  } catch (e) {
    debugPrint("error in text channel provider $e");
    yield [];
  }
}

final messageProvider = StreamProvider<List<MessageModel>>((ref) async* {
  try {
    await for (final messages in Services.message.getAllMessages()) {
      yield messages;
    }
  } catch (e) {
    debugPrint("error in message provider $e");
    yield [];
  }
});

final userProvder = StreamProvider.family((ref, int id) async* {
  try {
    await for (final user in Services.user.getUserById(id)) {
      yield user;
    }
  } catch (e) {
    debugPrint("error in user provider $e");
  }
});
