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
import 'package:mob_disocrd/data/repo/server_service.dart';
import 'package:mob_disocrd/data/repo/server_member_service.dart';
import 'package:mob_disocrd/data/repo/member_role_service.dart';
import 'package:mob_disocrd/data/repo/channel_permission_service.dart';
import 'package:mob_disocrd/data/repo/message_attachment_service.dart';
import 'package:mob_disocrd/data/repo/message_reaction_service.dart';
import 'package:mob_disocrd/data/repo/message_mention_service.dart';
import 'package:mob_disocrd/data/repo/dm_channel_service.dart';
import 'package:mob_disocrd/data/repo/dm_participant_service.dart';
import 'package:mob_disocrd/data/repo/invite_service.dart';
import 'package:mob_disocrd/data/repo/ban_service.dart';
import 'package:mob_disocrd/data/repo/emoji_service.dart';
import 'package:mob_disocrd/data/repo/voice_state_service.dart';
import 'package:mob_disocrd/data/repo/user_presence_service.dart';
import 'package:mob_disocrd/data/repo/audit_log_service.dart';

class Tables {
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

  // New services
  static final ServerService server = ServerService();
  static final ServerMemberService serverMember = ServerMemberService();
  static final MemberRoleService memberRole = MemberRoleService();
  static final ChannelPermissionService channelPermission =
      ChannelPermissionService();
  static final MessageAttachmentService messageAttachment =
      MessageAttachmentService();
  static final MessageReactionService messageReaction =
      MessageReactionService();
  static final MessageMentionService messageMention = MessageMentionService();
  static final DmChannelService dmChannel = DmChannelService();
  static final DmParticipantService dmParticipant = DmParticipantService();
  static final InviteService invite = InviteService();
  static final BanService ban = BanService();
  static final EmojiService emoji = EmojiService();
  static final VoiceStateService voiceState = VoiceStateService();
  static final UserPresenceService userPresence = UserPresenceService();
  static final AuditLogService auditLog = AuditLogService();
}
