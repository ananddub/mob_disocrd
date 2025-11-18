import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/message/message_service.pbgrpc.dart';

class MessageService {
  late MessageServiceClient _client;

  MessageService(ClientChannel channel) {
    _client = MessageServiceClient(channel, interceptors: [authInterceptor]);
  }

  Future<SendMessageResponse> sendMessage(SendMessageRequest request) async {
    return await _client.sendMessage(request);
  }

  Future<GetMessageResponse> getMessage(GetMessageRequest request) async {
    final value = await _client.getMessage(request);
    return value;
  }

  Future<EditMessageResponse> editMessage(EditMessageRequest request) async {
    return await _client.editMessage(request);
  }

  Future<DeleteMessageResponse> deleteMessage(
    DeleteMessageRequest request,
  ) async {
    return await _client.deleteMessage(request);
  }

  Future<PinMessageResponse> pinMessage(PinMessageRequest request) async {
    return await _client.pinMessage(request);
  }

  Future<UnpinMessageResponse> unpinMessage(UnpinMessageRequest request) async {
    return await _client.unpinMessage(request);
  }

  Future<GetPinnedMessagesResponse> getPinnedMessages(
    GetPinnedMessagesRequest request,
  ) async {
    return await _client.getPinnedMessages(request);
  }

  Future<AddReactionResponse> addReaction(AddReactionRequest request) async {
    return await _client.addReaction(request);
  }

  Future<RemoveReactionResponse> removeReaction(
    RemoveReactionRequest request,
  ) async {
    return await _client.removeReaction(request);
  }

  Future<GetReactionsResponse> getReactions(GetReactionsRequest request) async {
    return await _client.getReactions(request);
  }

  Future<SendTypingResponse> sendTyping(SendTypingRequest request) async {
    return await _client.sendTyping(request);
  }

  Future<BulkDeleteMessagesResponse> bulkDeleteMessages(
    BulkDeleteMessagesRequest request,
  ) async {
    return await _client.bulkDeleteMessages(request);
  }

  Future<SearchMessagesResponse> searchMessages(
    SearchMessagesRequest request,
  ) async {
    return await _client.searchMessages(request);
  }
}
