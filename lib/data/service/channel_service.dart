import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/channel/channel_service.pbgrpc.dart';

class ChannelService {
  late ChannelServiceClient _client;

  ChannelService(ClientChannel channel) {
    _client = ChannelServiceClient(channel, interceptors: [authInterceptor]);
  }

  Future<CreateChannelResponse> createChannel(
    CreateChannelRequest request,
  ) async {
    return await _client.createChannel(request);
  }

  Future<GetChannelResponse> getChannel(GetChannelRequest request) async {
    return await _client.getChannel(request);
  }

  Future<UpdateChannelResponse> updateChannel(
    UpdateChannelRequest request,
  ) async {
    return await _client.updateChannel(request);
  }

  Future<DeleteChannelResponse> deleteChannel(
    DeleteChannelRequest request,
  ) async {
    return await _client.deleteChannel(request);
  }

  Future<GetServerChannelsResponse> getServerChannels(
    GetServerChannelsRequest request,
  ) async {
    return await _client.getServerChannels(request);
  }

  Future<CreateCategoryResponse> createCategory(
    CreateCategoryRequest request,
  ) async {
    return await _client.createCategory(request);
  }

  Future<UpdateCategoryResponse> updateCategory(
    UpdateCategoryRequest request,
  ) async {
    return await _client.updateCategory(request);
  }

  Future<DeleteCategoryResponse> deleteCategory(
    DeleteCategoryRequest request,
  ) async {
    return await _client.deleteCategory(request);
  }

  Future<JoinChannelResponse> joinChannel(JoinChannelRequest request) async {
    return await _client.joinChannel(request);
  }

  Future<LeaveChannelResponse> leaveChannel(LeaveChannelRequest request) async {
    return await _client.leaveChannel(request);
  }

  Future<UpdateChannelPermissionsResponse> updateChannelPermissions(
    UpdateChannelPermissionsRequest request,
  ) async {
    return await _client.updateChannelPermissions(request);
  }

  Future<GetChannelPermissionsResponse> getChannelPermissions(
    GetChannelPermissionsRequest request,
  ) async {
    return await _client.getChannelPermissions(request);
  }

  Future<UpdateChannelPositionResponse> updateChannelPosition(
    UpdateChannelPositionRequest request,
  ) async {
    return await _client.updateChannelPosition(request);
  }
}
