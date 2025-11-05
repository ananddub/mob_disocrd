import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import '../api/gen/protobuf/service/user/user_service.pbgrpc.dart';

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

  Future<GetBlockedUsersResponse> getBlockedUsers(
    GetBlockedUsersRequest request,
  ) async {
    return await _client.getBlockedUsers(request);
  }
}
