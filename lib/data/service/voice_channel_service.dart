import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/voice_channel/voice_channel_service.pbgrpc.dart';

class VoiceChannelService {
  late VoiceChannelServiceClient _client;

  VoiceChannelService(ClientChannel channel) {
    _client = VoiceChannelServiceClient(
      channel,
      interceptors: [authInterceptor],
    );
  }

  Future<CreateVoiceChannelResponse> createVoiceChannel(
    CreateVoiceChannelRequest request,
  ) async {
    return await _client.createVoiceChannel(request);
  }

  Future<JoinVoiceChannelResponse> joinVoiceChannel(
    JoinVoiceChannelRequest request,
  ) async {
    return await _client.joinVoiceChannel(request);
  }

  Future<LeaveVoiceChannelResponse> leaveVoiceChannel(
    LeaveVoiceChannelRequest request,
  ) async {
    return await _client.leaveVoiceChannel(request);
  }

  Future<SendVoiceChatResponse> sendVoiceChat(
    SendVoiceChatRequest request,
  ) async {
    return await _client.sendVoiceChat(request);
  }
}
