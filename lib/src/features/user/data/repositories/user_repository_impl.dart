import 'package:flutter_assignment/src/features/user/data/datasources/user_remote_data_source.dart';
import 'package:flutter_assignment/src/features/user/domain/entities/app_user.dart';
import 'package:flutter_assignment/src/features/user/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  const UserRepositoryImpl(this._remoteDataSource);

  final UserRemoteDataSource _remoteDataSource;

  @override
  Future<List<AppUser>> getUsers() => _remoteDataSource.getUsers();
}
