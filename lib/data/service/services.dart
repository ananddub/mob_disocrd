import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import 'package:rxdart/transformers.dart';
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

class Services {
  static ClientChannel? _channel;
  static AuthService? _auth;
  static ChannelService? _channel_service;
  static DMService? _dm;
  static FriendService? _friend;
  static MessageService? _message;
  static ServerService? _server;
  static UserService? _user;
  static PermissionService? _permission;
  static TextChannelService? _textChannel;
  static VoiceChannelService? _voiceChannel;
  static SyncService? _sync;

  static void init(String host, int port) {
    if (_channel != null) return;
    _channel = ClientChannel(
      host,
      port: port,
      options: ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
    _auth = AuthService(_channel!);
    _channel_service = ChannelService(_channel!);
    _dm = DMService(_channel!);
    _friend = FriendService(_channel!);
    _message = MessageService(_channel!);
    _server = ServerService(_channel!);
    _user = UserService(_channel!);
    _permission = PermissionService(_channel!);
    _textChannel = TextChannelService(_channel!);
    _voiceChannel = VoiceChannelService(_channel!);
    _sync = SyncService(_channel!);
  }

  static AuthService get auth => _auth!;
  static ChannelService get channel => _channel_service!;
  static DMService get dm => _dm!;
  static FriendService get friend => _friend!;
  static MessageService get message => _message!;
  static ServerService get server => _server!;
  static UserService get user => _user!;
  static PermissionService get permission => _permission!;
  static TextChannelService get textChannel => _textChannel!;
  static VoiceChannelService get voiceChannel => _voiceChannel!;
  static SyncService get sync => _sync!;
  static bool _flag = true;
  static listenAuth() {
    if (!_flag) return;
    _flag = false;
    Tables.user
        .getMainUser()
        .watchSingleOrNull()
        .distinct()
        .whereNotNull()
        .listen((event) {
          authInterceptor.setToken(event.accessToken!);
        });
  }

  static Future<void> shutdown() => _channel?.shutdown() ?? Future.value();
}
