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

final serverProvider = FutureProvider<List<Channel>>((ref) async {
  try {
    final channels = await Services.channel.getAllChannels();
    // debugPrint("your channel $channels");
    if (channels == null) {
      return [];
    }
    return channels;
  } catch (e) {
    debugPrint("error in server provider $e");
    return [];
  }
});

Future<List<TextGroup>> getGroup(WidgetRef ref) async {
  try {
    final actchannel = ref.read(activeChannel);
    final topics = await Services.textGroup.getTextGroupById(actchannel!.id);
    if (topics == null) {
      return [];
    }
    return topics;
  } catch (e) {
    debugPrint("error in topics provider $e");
    return [];
  }
}

Future<List<TextChannel>> getTextChannel(id) async {
  try {
    final textchannels = await Services.textChannel.getTextChannelById(id);
    if (textchannels == null) {
      return [];
    }
    return textchannels;
  } catch (e) {
    debugPrint("error in text channel provider $e");
    return [];
  }
}

final messageProvider = FutureProvider<List<MessageModel>>((ref) async {
  try {
    return await Services.message.getAllMessages();
  } catch (e) {
    debugPrint("error in message provider $e");
    return [];
  }
});

final userProvder = FutureProvider.family((ref, int id) async {
  try {
    final user = await Services.user.getUserById(id);
    return user;
  } catch (e) {
    debugPrint("error in user provider $e");
    return null;
  }
});
