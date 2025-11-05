import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/auth/auth_service.pbgrpc.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:mob_disocrd/data/repo/user_service.dart';
import 'package:mob_disocrd/data/service/interceptor.dart';

class AuthService {
  late AuthServiceClient _client;
  final userRepo = Tables.user;
  AuthService(ClientChannel channel) {
    _client = AuthServiceClient(channel, interceptors: [authInterceptor]);
  }

  Future<RegisterResponse> register(RegisterRequest request) async {
    final value = await _client.register(request);
    return value;
  }

  Future<LoginResponse> login(LoginRequest request) async {
    final value = await _client.login(request);
    final user = value.user;
    await userRepo.createUser(
      username: user.username,
      email: user.email,
      fullName: user.fullName,
      profilePic: user.profilePic,
      isMain: true,
      status: user.status,
      bio: user.bio,
      colorCode: user.colorCode,
      backgroundColor: user.backgroundColor,
      backgroundPic: user.backgroundPic,
      id: user.id,
      accessToken: value.accessToken,
      refreshToken: value.refreshToken,
    );
    return value;
  }

  Future<LogoutResponse> logout(LogoutRequest request) async {
    await userRepo.deleteAllUsers();
    return await _client.logout(request);
  }

  Future<RefreshTokenResponse> refreshToken(RefreshTokenRequest request) async {
    final user = await userRepo.getMainUser().getSingleOrNull();
    if (user == null) {
      throw Exception("No main user found for refreshing token.");
    }

    final value = await _client.refreshToken(request);
    await userRepo.updateAccessAndRefreshToken(
      value.accessToken,
      value.refreshToken,
      1,
    );
    return value;
  }

  Future<VerifyEmailResponse> verifyEmail(VerifyEmailRequest request) async {
    return await _client.verifyEmail(request);
  }

  Future<ForgotPasswordResponse> forgotPassword(
    ForgotPasswordRequest request,
  ) async {
    return await _client.forgotPassword(request);
  }

  Future<ResetPasswordResponse> resetPassword(
    ResetPasswordRequest request,
  ) async {
    return await _client.resetPassword(request);
  }

  Future<ChangePasswordResponse> changePassword(
    ChangePasswordRequest request,
  ) async {
    return await _client.changePassword(request);
  }

  Future<Enable2FAResponse> enable2FA(Enable2FARequest request) async {
    return await _client.enable2FA(request);
  }

  Future<Verify2FAResponse> verify2FA(Verify2FARequest request) async {
    return await _client.verify2FA(request);
  }
}
