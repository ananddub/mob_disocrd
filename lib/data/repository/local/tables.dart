import 'package:mob_disocrd/data/repository/local/channel.dart';
import 'package:mob_disocrd/data/repository/local/test_group.dart';
import 'package:mob_disocrd/data/repository/local/user.dart';
import 'package:mob_disocrd/data/repository/local/message.dart';
import 'package:mob_disocrd/data/repository/local/text_channel.dart';
import 'package:mob_disocrd/data/repository/local/text_message.dart';
import 'package:mob_disocrd/data/repository/local/voice_channel.dart';
import 'package:mob_disocrd/data/repository/local/voice_chat.dart';
import 'package:mob_disocrd/data/repository/local/friend.dart';
import 'package:mob_disocrd/data/repository/local/channel_member.dart';
import 'package:mob_disocrd/data/repository/local/permission.dart';
import 'package:mob_disocrd/data/repository/local/role.dart';
import 'package:mob_disocrd/data/repository/local/sync.dart';

class Tables {
  static final channel = Channel();
  static final user = UserRepo();
  static final message = Message();
  static final textChannel = TextChannel();
  static final textMessage = TextMessage();
  static final textGroup = TextGroupRepo();
  static final voiceChannel = VoiceChannel();
  static final voiceChat = VoiceChat();
  static final friend = Friend();
  static final channelMember = ChannelMember();
  static final permission = Permission();
  static final role = Role();
  static final sync = Sync();

  Future<void> init() async {
    await channel.init();
    await user.init();
    await message.init();
    await textMessage.init();
    await voiceChannel.init();
    await voiceChat.init();
    await friend.init();
    await channelMember.init();
    await permission.init();
    await role.init();
    await sync.init();
    await textChannel.init();
    await textGroup.init();
  }

  Future<void> drop() async {
    await channel.drop();
    await user.drop();
    await message.drop();
    await textMessage.drop();
    await voiceChannel.drop();
    await voiceChat.drop();
    await friend.drop();
    await channelMember.drop();
    await permission.drop();
    await role.drop();
    await sync.drop();
    await textChannel.drop();
    await textGroup.drop();
  }

  void truncate() async {
    await channel.truncate();
    await user.truncate();
    await message.truncate();
    await textMessage.truncate();
    await voiceChannel.truncate();
    await voiceChat.truncate();
    await friend.truncate();
    await channelMember.truncate();
    await permission.truncate();
    await role.truncate();
    await sync.truncate();
    await textChannel.truncate();
    await textGroup.truncate();
  }
}
