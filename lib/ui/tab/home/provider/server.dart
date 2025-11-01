import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:mob_disocrd/ui/tab/home/widget/sidebar.dart';

final serverProvider = StreamProvider<List<ChannelData?>>((ref) {
  return Tables.channel.getAllChannels().watch();
});

Stream<List<TextGroupData?>> getGroup(WidgetRef ref) {
  final actchannel = ref.read(activeChannel);
  return Tables.textGroup.getTextGroupById(actchannel!.id).watch();
}

Stream<List<TextChannelData?>> getTextChannel(id) {
  return Tables.textChannel.getTextChannelById(id).watch();
}

final messageProvider = StreamProvider<List<MessageData>?>((ref) {
  return Tables.message.getAllMessages().watch();
});

final userProvder = FutureProvider.family((ref, int id) {
  return Tables.user.getUserById(id).getSingleOrNull();
});
