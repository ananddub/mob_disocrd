import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:grpc/grpc.dart';
import 'package:mob_disocrd/core/app_route.dart';
import 'package:mob_disocrd/data/api/gen/protobuf/service/auth/auth_service.pb.dart';
import 'package:mob_disocrd/data/service/auth_service.dart';
import 'package:mob_disocrd/data/service/services.dart';

final loginViewModelProvider = Provider.autoDispose<_LoginViewModel>((ref) {
  return _LoginViewModel(ref);
});

class _LoginViewModel {
  final AuthService _authService = Services.auth;
  final Ref _ref;

  BuildContext? _context;
  final isLoading = ValueNotifier<bool>(false);
  final loginSuccess = ValueNotifier<bool>(false);
  final emailErrorMessage = ValueNotifier<String?>(null);
  final passwordErrorMessage = ValueNotifier<String?>(null);
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  _LoginViewModel(this._ref) {
    _init();
  }

  Future<void> _init() async {
    _ref.onDispose(() {
      dispose();
    });
  }

  Future<void> login() async {
    isLoading.value = true;
    emailErrorMessage.value = isEmailValid(emailController.text);
    passwordErrorMessage.value = isPasswordValid(passwordController.text);

    if (emailErrorMessage.value != null || passwordErrorMessage.value != null) {
      isLoading.value = false;
      loginSuccess.value = false;
      return;
    }

    try {
      await _authService.login(
        LoginRequest(
          username: emailController.text,
          password: passwordController.text,
        ),
      );
      loginSuccess.value = true;
      await Future.delayed(Duration(seconds: 1));
      navigateToHome();
    } on GrpcError catch (e) {
      loginSuccess.value = false;
      emailErrorMessage.value = e.message.toString();
    } catch (e) {
      loginSuccess.value = false;
      emailErrorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  void setContext(BuildContext context) {
    _context = context;
  }

  void onTyping() {
    if (emailErrorMessage.value == null && passwordErrorMessage.value == null) {
      return;
    }
    emailErrorMessage.value = null;
    passwordErrorMessage.value = null;
  }

  void navigateToHome() {
    if (_context != null && _context!.mounted) {
      _context!.go(AppRoute.tabbar);
    }
  }

  String? isEmailValid(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(email)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  String? isPasswordValid(String password) {
    if (password.length < 6) {
      return 'Password must be at least 6 characters long.';
    }
    return null;
  }

  void dispose() {
    isLoading.dispose();
    loginSuccess.dispose();
    emailErrorMessage.dispose();
    passwordErrorMessage.dispose();
    emailController.dispose();
    passwordController.dispose();
  }
}
