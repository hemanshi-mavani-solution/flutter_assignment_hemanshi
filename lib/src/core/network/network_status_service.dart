import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';

class NetworkStatusService {
  NetworkStatusService({
    required Connectivity connectivity,
    required Dio dio,
  })  : _connectivity = connectivity,
        _dio = dio;

  final Connectivity _connectivity;
  final Dio _dio;

  final StreamController<bool> _controller = StreamController<bool>.broadcast();
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  bool _lastEmittedStatus = true;

  Stream<bool> watch() {
    _subscription ??= _connectivity.onConnectivityChanged.listen(_onConnectivityChanged);
    _controller.add(_lastEmittedStatus);
    _emitCurrentStatus();
    return _controller.stream;
  }

  Future<void> refresh() => _emitCurrentStatus();

  Future<void> _onConnectivityChanged(List<ConnectivityResult> results) async {
    final bool status = await _computeStatus(results);
    _lastEmittedStatus = status;
    _controller.add(status);
  }

  Future<void> _emitCurrentStatus() async {
    final List<ConnectivityResult> current = await _connectivity.checkConnectivity();
    final bool status = await _computeStatus(current);
    _lastEmittedStatus = status;
    _controller.add(status);
  }

  Future<bool> _computeStatus(List<ConnectivityResult> results) async {
    if (results.isEmpty ||
        results.every((ConnectivityResult result) => result == ConnectivityResult.none)) {
      return false;
    }
    return _hasInternetAccess();
  }

  Future<bool> _hasInternetAccess() async {
    for (int attempt = 0; attempt < 2; attempt++) {
      try {
        final Response<dynamic> response = await _dio.get<dynamic>(
          '/products?limit=1',
          options: Options(
            sendTimeout: const Duration(seconds: 2),
            receiveTimeout: const Duration(seconds: 2),
            validateStatus: (int? statusCode) =>
                statusCode != null && statusCode >= 200 && statusCode < 500,
          ),
        );
        if (response.statusCode != null) {
          return true;
        }
      } on DioException {
        if (attempt == 0) {
          await Future<void>.delayed(const Duration(milliseconds: 350));
        }
      }
    }
    return false;
  }

  void dispose() {
    _subscription?.cancel();
    _controller.close();
  }
}
