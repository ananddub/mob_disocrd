import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/schema/friend.pb.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/friend/friend_service.pbgrpc.dart';

class FriendService {
  late FriendServiceClient _client;

  FriendService(ClientChannel channel) {
    _client = FriendServiceClient(channel, interceptors: [authInterceptor]);
  }

  Future<SendFriendRequestResponse> sendFriendRequest(
    SendFriendRequestRequest request,
  ) async {
    return await _client.sendFriendRequest(request);
  }

  Future<AcceptFriendRequestResponse> acceptFriendRequest(
    AcceptFriendRequestRequest request,
  ) async {
    return await _client.acceptFriendRequest(request);
  }

  Future<RejectFriendRequestResponse> rejectFriendRequest(
    RejectFriendRequestRequest request,
  ) async {
    return await _client.rejectFriendRequest(request);
  }

  Future<RemoveFriendResponse> removeFriend(RemoveFriendRequest request) async {
    return await _client.removeFriend(request);
  }

  Stream<Friend> getFriendRequests(StreamFriendUpdatesRequest request) {
    return _client.streamFriendUpdates(request);
  }
  // Future<BlockResponse> blockFriend(BlockRequest request) async {
  //   return await _client.blockFriend(request);
  // }

  // Future<UnblockResponse> unblockFriend(UnblockRequest request) async {
  //   return await _client.unblockFriend(request);
  // }

  // Future<UpdateAliasNameResponse> updateAliasName(
  //   UpdateAliasNameRequest request,
  // ) async {
  //   return await _client.updateAliasName(request);
  // }
}
