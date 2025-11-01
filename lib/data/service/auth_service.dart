import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/auth/auth_service.pbgrpc.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';

class AuthService {
  late AuthServiceClient _client;

  AuthService(ClientChannel channel) {
    _client = AuthServiceClient(channel, interceptors: [authInterceptor]);
  }

  Future<RegisterResponse> register(RegisterRequest request) async {
    return await _client.register(request);
  }

  Future<LoginResponse> login(LoginRequest request) async {
    return await _client.login(request);
  }

  Future<LogoutResponse> logout(LogoutRequest request) async {
    return await _client.logout(request);
  }

  Future<RefreshTokenResponse> refreshToken(RefreshTokenRequest request) async {
    return await _client.refreshToken(request);
  }

  Future<VerifyEmailResponse> verifyEmail(VerifyEmailRequest request) async {
    return await _client.verifyEmail(request);
  }

  Future<ForgotPasswordResponse> forgotPassword(ForgotPasswordRequest request) async {
    return await _client.forgotPassword(request);
  }

  Future<ResetPasswordResponse> resetPassword(ResetPasswordRequest request) async {
    return await _client.resetPassword(request);
  }

  Future<ChangePasswordResponse> changePassword(ChangePasswordRequest request) async {
    return await _client.changePassword(request);
  }

  Future<Enable2FAResponse> enable2FA(Enable2FARequest request) async {
    return await _client.enable2FA(request);
  }

  Future<Verify2FAResponse> verify2FA(Verify2FARequest request) async {
    return await _client.verify2FA(request);
  }
}
