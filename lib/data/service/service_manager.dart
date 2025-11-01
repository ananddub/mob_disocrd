import 'package:grpc/grpc.dart';
import 'auth_service.dart';
import 'channel_service.dart';
import 'dm_service.dart';
import 'friend_service.dart';
import 'message_service.dart';
import 'server_service.dart';
import 'user_service.dart';
import 'permission_service.dart';
import 'text_channel_service.dart';
import 'voice_channel_service.dart';
import 'sync_service.dart';

class ServiceManager {
  late ClientChannel _channel;
  late AuthService _authService;
  late ChannelService _channelService;
  late DMService _dmService;
  late FriendService _friendService;
  late MessageService _messageService;
  late ServerService _serverService;
  late UserService _userService;
  late PermissionService _permissionService;
  late TextChannelService _textChannelService;
  late VoiceChannelService _voiceChannelService;
  late SyncService _syncService;

  ServiceManager({required String host, required int port}) {
    _channel = ClientChannel(
      host,
      port: port,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
    _initServices();
  }

  void _initServices() {
    _authService = AuthService(_channel);
    _channelService = ChannelService(_channel);
    _dmService = DMService(_channel);
    _friendService = FriendService(_channel);
    _messageService = MessageService(_channel);
    _serverService = ServerService(_channel);
    _userService = UserService(_channel);
    _permissionService = PermissionService(_channel);
    _textChannelService = TextChannelService(_channel);
    _voiceChannelService = VoiceChannelService(_channel);
    _syncService = SyncService(_channel);
  }

  AuthService get auth => _authService;
  ChannelService get channel => _channelService;
  DMService get dm => _dmService;
  FriendService get friend => _friendService;
  MessageService get message => _messageService;
  ServerService get server => _serverService;
  UserService get user => _userService;
  PermissionService get permission => _permissionService;
  TextChannelService get textChannel => _textChannelService;
  VoiceChannelService get voiceChannel => _voiceChannelService;
  SyncService get sync => _syncService;

  Future<void> shutdown() async {
    await _channel.shutdown();
  }
}
