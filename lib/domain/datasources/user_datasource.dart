import 'package:dart_either/dart_either.dart';

import 'package:prueba_tecnica/core/core.dart';
import 'package:prueba_tecnica/domain/domain.dart';

abstract class UserDatasource {
  Future<Either<Failure, dynamic>> getAllUsers();
  Future<Either<Failure, dynamic>> insertUser(UserEntity user);
  Future<Either<Failure, dynamic>> updateUser(UserEntity user);
  Future<Either<Failure, dynamic>> deleteUserById(String id);
  Future<Either<Failure, dynamic>> getUserById(String id);
}
