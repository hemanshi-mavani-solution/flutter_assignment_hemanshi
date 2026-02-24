import 'package:flutter_assignment/src/features/user/domain/entities/app_user.dart';

abstract class UserRepository {
  Future<List<AppUser>> getUsers();
}
