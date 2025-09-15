import 'package:mob_disocrd/data/service/permission_service.dart';
import 'package:mob_disocrd/data/service/message_service.dart';
import 'package:mob_disocrd/data/service/channel_service.dart';
import 'package:mob_disocrd/data/service/text_message_service.dart';
import 'package:mob_disocrd/data/service/text_channel_service.dart';
import 'package:mob_disocrd/data/service/voice_channel_service.dart';
import 'package:mob_disocrd/data/service/voice_chat_service.dart';
import 'package:mob_disocrd/data/service/sync_service.dart';
import 'package:mob_disocrd/data/service/channel_member_service.dart';
import 'package:mob_disocrd/data/service/friend_service.dart';
import 'package:mob_disocrd/data/service/user_service.dart';
import 'package:mob_disocrd/data/service/role_service.dart';
import 'package:mob_disocrd/data/service/text_group_service.dart';

class Services {
  static final PermissionService permission = PermissionService();
  static final MessageService message = MessageService();
  static final ChannelService channel = ChannelService();
  static final TextMessageService textMessage = TextMessageService();
  static final TextChannelService textChannel = TextChannelService();
  static final VoiceChannelService voiceChannel = VoiceChannelService();
  static final VoiceChatService voiceChat = VoiceChatService();
  static final SyncService sync = SyncService();
  static final ChannelMemberService channelMember = ChannelMemberService();
  static final FriendService friend = FriendService();
  static final UserService user = UserService();
  static final RoleService role = RoleService();
  static final TextGroupService textGroup = TextGroupService();
}
