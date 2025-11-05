import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import '../api/gen/protobuf/service/dm/dm_service.pbgrpc.dart';

class DMService {
  late DirectMessageServiceClient _client;

  DMService(ClientChannel channel) {
    _client = DirectMessageServiceClient(
      channel,
      interceptors: [authInterceptor],
    );
  }

  Future<CreateDMChannelResponse> createDMChannel(
    CreateDMChannelRequest request,
  ) async {
    return await _client.createDMChannel(request);
  }

  Future<CreateGroupDMResponse> createGroupDM(
    CreateGroupDMRequest request,
  ) async {
    return await _client.createGroupDM(request);
  }

  Future<GetDMChannelResponse> getDMChannel(GetDMChannelRequest request) async {
    return await _client.getDMChannel(request);
  }

  Future<GetUserDMChannelsResponse> getUserDMChannels(
    GetUserDMChannelsRequest request,
  ) async {
    return await _client.getUserDMChannels(request);
  }

  Future<CloseDMChannelResponse> closeDMChannel(
    CloseDMChannelRequest request,
  ) async {
    return await _client.closeDMChannel(request);
  }

  Future<AddUserToGroupDMResponse> addUserToGroupDM(
    AddUserToGroupDMRequest request,
  ) async {
    return await _client.addUserToGroupDM(request);
  }

  Future<RemoveUserFromGroupDMResponse> removeUserFromGroupDM(
    RemoveUserFromGroupDMRequest request,
  ) async {
    return await _client.removeUserFromGroupDM(request);
  }

  Future<UpdateGroupDMResponse> updateGroupDM(
    UpdateGroupDMRequest request,
  ) async {
    return await _client.updateGroupDM(request);
  }

  Future<SendDMResponse> sendDM(SendDMRequest request) async {
    return await _client.sendDM(request);
  }

  Future<EditDMResponse> editDM(EditDMRequest request) async {
    return await _client.editDM(request);
  }

  Future<DeleteDMResponse> deleteDM(DeleteDMRequest request) async {
    return await _client.deleteDM(request);
  }

  Future<MarkAsReadResponse> markAsRead(MarkAsReadRequest request) async {
    return await _client.markAsRead(request);
  }
}
