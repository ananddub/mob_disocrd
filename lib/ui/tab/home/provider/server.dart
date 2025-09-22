import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/service/service.dart';
import 'package:mob_disocrd/ui/tab/home/widget/sidebar.dart';

final serverProvider = StreamProvider<List<ChannelData?>>((ref) {
  return Services.channel.getAllChannels().watch();
});

Stream<List<TextGroupData?>> getGroup(WidgetRef ref) {
  final actchannel = ref.read(activeChannel);
  return Services.textGroup.getTextGroupById(actchannel!.id).watch();
}

Stream<List<TextChannelData?>> getTextChannel(id) {
  return Services.textChannel.getTextChannelById(id).watch();
}

final messageProvider = StreamProvider<List<MessageData>?>((ref) {
  return Services.message.getAllMessages().watch();
});

final userProvder = StreamProvider.family((ref, int id) {
  return Services.user.getUserById(id).watchSingleOrNull();
});
