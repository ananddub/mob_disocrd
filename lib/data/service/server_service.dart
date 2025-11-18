import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/server/server_service.pbgrpc.dart';

class ServerService {
  late ServerServiceClient _client;

  ServerService(ClientChannel channel) {
    _client = ServerServiceClient(channel, interceptors: [authInterceptor]);
  }

  Future<CreateServerResponse> createServer(CreateServerRequest request) async {
    return await _client.createServer(request);
  }

  Future<GetServerResponse> getServer(GetServerRequest request) async {
    return await _client.getServer(request);
  }

  Future<UpdateServerResponse> updateServer(UpdateServerRequest request) async {
    return await _client.updateServer(request);
  }

  Future<DeleteServerResponse> deleteServer(DeleteServerRequest request) async {
    return await _client.deleteServer(request);
  }

  Future<GetUserServersResponse> getUserServers(
    GetUserServersRequest request,
  ) async {
    return await _client.getUserServers(request);
  }

  Future<AddMemberResponse> addMember(AddMemberRequest request) async {
    return await _client.addMember(request);
  }

  Future<RemoveMemberResponse> removeMember(RemoveMemberRequest request) async {
    return await _client.removeMember(request);
  }

  Future<UpdateMemberResponse> updateMember(UpdateMemberRequest request) async {
    return await _client.updateMember(request);
  }

  Future<KickMemberResponse> kickMember(KickMemberRequest request) async {
    return await _client.kickMember(request);
  }

  Future<BanMemberResponse> banMember(BanMemberRequest request) async {
    return await _client.banMember(request);
  }

  Future<UnbanMemberResponse> unbanMember(UnbanMemberRequest request) async {
    return await _client.unbanMember(request);
  }

  Future<CreateInviteResponse> createInvite(CreateInviteRequest request) async {
    return await _client.createInvite(request);
  }

  Future<GetInviteResponse> getInvite(GetInviteRequest request) async {
    return await _client.getInvite(request);
  }

  Future<DeleteInviteResponse> deleteInvite(DeleteInviteRequest request) async {
    return await _client.deleteInvite(request);
  }

  Future<GetServerInvitesResponse> getServerInvites(
    GetServerInvitesRequest request,
  ) async {
    return await _client.getServerInvites(request);
  }

  Future<JoinServerWithInviteResponse> joinServerWithInvite(
    JoinServerWithInviteRequest request,
  ) async {
    return await _client.joinServerWithInvite(request);
  }

  Future<CreateEmojiResponse> createEmoji(CreateEmojiRequest request) async {
    return await _client.createEmoji(request);
  }

  Future<DeleteEmojiResponse> deleteEmoji(DeleteEmojiRequest request) async {
    return await _client.deleteEmoji(request);
  }

  Future<GetServerEmojisResponse> getServerEmojis(
    GetServerEmojisRequest request,
  ) async {
    return await _client.getServerEmojis(request);
  }
}
