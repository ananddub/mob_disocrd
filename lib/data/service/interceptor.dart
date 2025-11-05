import 'package:grpc/grpc.dart';

class AuthInterceptor implements ClientInterceptor {
  String? _token;

  void setToken(String token) => _token = token;

  @override
  ResponseStream<R> interceptStreaming<Q, R>(
    ClientMethod<Q, R> method,
    Stream<Q> requests,
    CallOptions options,
    ClientStreamingInvoker<Q, R> invoker,
  ) {
    return invoker(method, requests, _addAuth(options));
  }

  @override
  ResponseFuture<R> interceptUnary<Q, R>(
    ClientMethod<Q, R> method,
    Q request,
    CallOptions options,
    ClientUnaryInvoker<Q, R> invoker,
  ) {
    return invoker(method, request, _addAuth(options));
  }

  CallOptions _addAuth(CallOptions options) {
    if (_token != null) {
      return options.mergedWith(
        CallOptions(metadata: {'authorization': 'Bearer $_token'}),
      );
    }
    return options;
  }
}

AuthInterceptor authInterceptor = AuthInterceptor();
