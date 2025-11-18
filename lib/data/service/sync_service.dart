import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/sync/sync.pbgrpc.dart';

class SyncService {
  late SyncServiceClient _client;

  SyncService(ClientChannel channel) {
    _client = SyncServiceClient(channel, interceptors: [authInterceptor]);
  }

  Future<SyncFriendsResponse> syncFriends(SyncDataRequest request) async {
    return await _client.syncFriends(request);
  }

  Future<SyncMessagesResponse> syncMessages(SyncDataRequest request) async {
    return await _client.syncMessages(request);
  }

  Future<SyncServersResponse> syncServers(SyncDataRequest request) async {
    return await _client.syncServers(request);
  }

  Future<SyncChannelsResponse> syncChannels(SyncDataRequest request) async {
    return await _client.syncChannels(request);
  }

  Future<SyncUserProfileResponse> syncUserProfile(
    SyncDataRequest request,
  ) async {
    return await _client.syncUserProfile(request);
  }

  Future<SyncVoiceChannelsResponse> syncVoiceChannels(
    SyncDataRequest request,
  ) async {
    return await _client.syncVoiceChannels(request);
  }

  Future<SyncTextChannelsResponse> syncTextChannels(
    SyncDataRequest request,
  ) async {
    return await _client.syncTextChannels(request);
  }

  Future<SyncDirectMessagesResponse> syncDirectMessages(
    SyncDataRequest request,
  ) async {
    return await _client.syncDirectMessages(request);
  }

  Future<SyncPermissionsResponse> syncPermissions(
    SyncDataRequest request,
  ) async {
    return await _client.syncPermissions(request);
  }

  Future<SyncAllResponse> syncAll(SyncAllRequest request) async {
    return await _client.syncAll(request);
  }
}
