import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/permission/permission_service.pbgrpc.dart';

class PermissionService {
  late PermissionServiceClient _client;

  PermissionService(ClientChannel channel) {
    _client = PermissionServiceClient(channel, interceptors: [authInterceptor]);
  }

  Future<CreatePermissionResponse> createPermission(
    CreatePermissionRequest request,
  ) async {
    return await _client.createPermission(request);
  }

  Future<GetPermissionsResponse> getPermissions(
    GetPermissionsRequest request,
  ) async {
    return await _client.getPermissions(request);
  }

  Future<CreateRoleResponse> createRole(CreateRoleRequest request) async {
    return await _client.createRole(request);
  }

  Future<GetRolesResponse> getRoles(GetRolesRequest request) async {
    return await _client.getRoles(request);
  }
}
