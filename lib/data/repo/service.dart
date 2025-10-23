import 'package:mob_disocrd/data/repo/permission_service.dart';
import 'package:mob_disocrd/data/repo/message_service.dart';
import 'package:mob_disocrd/data/repo/channel_service.dart';
import 'package:mob_disocrd/data/repo/text_message_service.dart';
import 'package:mob_disocrd/data/repo/text_channel_service.dart';
import 'package:mob_disocrd/data/repo/voice_channel_service.dart';
import 'package:mob_disocrd/data/repo/voice_chat_service.dart';
import 'package:mob_disocrd/data/repo/sync_service.dart';
import 'package:mob_disocrd/data/repo/channel_member_service.dart';
import 'package:mob_disocrd/data/repo/friend_service.dart';
import 'package:mob_disocrd/data/repo/user_service.dart';
import 'package:mob_disocrd/data/repo/role_service.dart';
import 'package:mob_disocrd/data/repo/text_group_service.dart';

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
