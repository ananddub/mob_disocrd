import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/schema/user.pb.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/friend/friend_service.pb.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/user/user_service.pbgrpc.dart';

class UserService {
  late UserServiceClient _client;

  UserService(ClientChannel channel) {
    _client = UserServiceClient(channel, interceptors: [authInterceptor]);
  }

  Future<GetUserResponse> getUser(GetUserRequest request) async {
    return await _client.getUser(request);
  }

  Future<UpdateUserResponse> updateUser(UpdateUserRequest request) async {
    return await _client.updateUser(request);
  }

  Future<GetUserProfileResponse> getUserProfile(
    GetUserProfileRequest request,
  ) async {
    return await _client.getUserProfile(request);
  }

  Future<DeleteUserResponse> deleteUser(DeleteUserRequest request) async {
    return await _client.deleteUser(request);
  }

  Future<UpdateStatusResponse> updateStatus(UpdateStatusRequest request) async {
    return await _client.updateStatus(request);
  }

  Future<GetUserPresenceResponse> getUserPresence(
    GetUserPresenceRequest request,
  ) async {
    return await _client.getUserPresence(request);
  }

  Future<SetCustomStatusResponse> setCustomStatus(
    SetCustomStatusRequest request,
  ) async {
    return await _client.setCustomStatus(request);
  }

  Future<UpdateUserSettingsResponse> updateUserSettings(
    UpdateUserSettingsRequest request,
  ) async {
    return await _client.updateUserSettings(request);
  }

  Future<GetUserSettingsResponse> getUserSettings(
    GetUserSettingsRequest request,
  ) async {
    return await _client.getUserSettings(request);
  }

  Future<BlockUserResponse> blockUser(BlockUserRequest request) async {
    return await _client.blockUser(request);
  }

  Future<UnblockUserResponse> unblockUser(UnblockUserRequest request) async {
    return await _client.unblockUser(request);
  }

  // Future<GetBlockedUsersResponse> getBlockedUsers(
  //   GetBlockedUsersRequest request,
  // ) async {
  //   return await _client.getBlockedUsers(request);
  // }

  Stream<User> streamUserUpdates(StreamUserUpdatesRequest request) {
    return _client.streamUserUpdates(request).map((user) {
      Tables.user.createUser(
        username: user.username,
        email: user.email,
        fullName: user.fullName,
        profilePic: user.profilePic,
        status: user.status,
        customStatus: user.customStatus,
        bio: user.bio,
        colorCode: user.colorCode,
        backgroundColor: user.backgroundColor,
        backgroundPic: user.backgroundPic,
        executeMain: true,
        id: user.id,
        isMain: true,
      );
      return user;
    });
  }

  Stream<User> streamUserFriendUpdates(StreamUserUpdatesRequest request) {
    return _client.streamUserFriendUpdates(request).map((user) {
      Tables.user.createUser(
        username: user.username,
        email: user.email,
        fullName: user.fullName,
        profilePic: user.profilePic,
        status: user.status,
        customStatus: user.customStatus,
        bio: user.bio,
        colorCode: user.colorCode,
        backgroundColor: user.backgroundColor,
        backgroundPic: user.backgroundPic,
        executeMain: false,
        id: user.id,
        isMain: false,
      );
      return user;
    });
  }
}
