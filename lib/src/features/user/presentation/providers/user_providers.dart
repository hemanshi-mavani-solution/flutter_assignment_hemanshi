import 'package:flutter_assignment/src/core/providers/core_providers.dart';
import 'package:flutter_assignment/src/features/user/data/datasources/user_remote_data_source.dart';
import 'package:flutter_assignment/src/features/user/data/repositories/user_repository_impl.dart';
import 'package:flutter_assignment/src/features/user/domain/entities/app_user.dart';
import 'package:flutter_assignment/src/features/user/domain/repositories/user_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userRemoteDataSourceProvider = Provider<UserRemoteDataSource>(
  (Ref ref) => UserRemoteDataSource(ref.watch(dioProvider)),
);

final userRepositoryProvider = Provider<UserRepository>(
  (Ref ref) => UserRepositoryImpl(ref.watch(userRemoteDataSourceProvider)),
);

final usersProvider = FutureProvider<List<AppUser>>(
  (Ref ref) => ref.watch(userRepositoryProvider).getUsers(),
);
