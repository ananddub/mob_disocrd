import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/dm/dm_service.pbgrpc.dart';

class DMService {
  late DirectMessageServiceClient _client;

  DMService(ClientChannel channel) {
    _client = DirectMessageServiceClient(
      channel,
      interceptors: [authInterceptor],
    );
  }
}
