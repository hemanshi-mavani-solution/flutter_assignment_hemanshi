import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_assignment/src/core/network/network_status_service.dart';
import 'package:flutter_assignment/src/core/providers/core_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final connectivityProvider = Provider<Connectivity>((Ref ref) => Connectivity());

final networkStatusServiceProvider = Provider<NetworkStatusService>((Ref ref) {
  final NetworkStatusService service = NetworkStatusService(
    connectivity: ref.watch(connectivityProvider),
    dio: ref.watch(dioProvider),
  );
  ref.onDispose(service.dispose);
  return service;
});

final networkStatusProvider = StreamProvider<bool>(
  (Ref ref) => ref.watch(networkStatusServiceProvider).watch(),
);
