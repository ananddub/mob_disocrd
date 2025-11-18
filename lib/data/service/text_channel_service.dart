import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/text_channel/text_channel_service.pbgrpc.dart';

class TextChannelService {
  late TextChannelServiceClient _client;

  TextChannelService(ClientChannel channel) {
    _client = TextChannelServiceClient(
      channel,
      interceptors: [authInterceptor],
    );
  }

  Future<CreateTextGroupResponse> createTextGroup(
    CreateTextGroupRequest request,
  ) async {
    return await _client.createTextGroup(request);
  }

  Future<CreateTextChannelResponse> createTextChannel(
    CreateTextChannelRequest request,
  ) async {
    return await _client.createTextChannel(request);
  }

  Future<ArchiveTextChannelResponse> archiveTextChannel(
    ArchiveTextChannelRequest request,
  ) async {
    return await _client.archiveTextChannel(request);
  }
}
