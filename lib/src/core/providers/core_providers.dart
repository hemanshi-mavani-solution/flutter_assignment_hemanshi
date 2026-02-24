import 'package:dio/dio.dart';
import 'package:flutter_assignment/src/core/network/dio_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioClientProvider = Provider<DioClient>((ref) => DioClient());

final dioProvider = Provider<Dio>((ref) => ref.watch(dioClientProvider).dio);
