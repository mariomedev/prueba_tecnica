import 'package:dart_either/dart_either.dart';
import 'package:prueba_tecnica/core/core.dart';
import 'package:prueba_tecnica/domain/domain.dart';

class FakeUserRepository implements UserRepository {
  // preset results
  Either<Failure, List<UserEntity>>? getAllUsersResult;
  Either<Failure, void>? createUserResult;
  Either<Failure, void>? updateUserResult;
  Either<Failure, void>? deleteUserResult;
  Either<Failure, UserEntity>? getUserByIdResult;

  // call counters
  int getAllUsersCalls = 0;
  int createUserCalls = 0;
  int updateUserCalls = 0;
  int deleteUserCalls = 0;
  int getUserByIdCalls = 0;

  @override
  Future<Either<Failure, List<UserEntity>>> getAllUsers() async {
    getAllUsersCalls++;
    return getAllUsersResult ?? Either.left(DatabaseFailure('no result set'));
  }

  @override
  Future<Either<Failure, void>> createUser(UserEntity user) async {
    createUserCalls++;
    return createUserResult ?? Either.left(DatabaseFailure('no result set'));
  }

  @override
  Future<Either<Failure, void>> updateUser(UserEntity user) async {
    updateUserCalls++;
    return updateUserResult ?? Either.left(DatabaseFailure('no result set'));
  }

  @override
  Future<Either<Failure, void>> deleteUser(String id) async {
    deleteUserCalls++;
    return deleteUserResult ?? Either.left(DatabaseFailure('no result set'));
  }

  @override
  Future<Either<Failure, UserEntity>> getUserById(String id) async {
    getUserByIdCalls++;
    return getUserByIdResult ?? Either.left(DatabaseFailure('no result set'));
  }
}
