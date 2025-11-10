import 'package:dart_either/dart_either.dart';
import 'package:prueba_tecnica/core/failures/failures.dart';
import 'package:prueba_tecnica/domain/domain.dart';
import 'package:prueba_tecnica/infrastructure/infrastructure.dart';

class UserRepositoryImpl implements UserRepository {
  final UserDatasource datasource;

  UserRepositoryImpl({required this.datasource});

  @override
  Future<Either<Failure, void>> createUser(UserEntity user) async {
    try {
      final result = await datasource.insertUser(user);
      return result.fold(
        ifLeft: (error) => Either.left(error),
        ifRight: (_) => Either.right(null),
      );
    } catch (e) {
      return Either.left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteUser(String id) async {
    try {
      final result = await datasource.deleteUserById(id);
      return result.fold(
        ifLeft: (error) => Either.left(error),
        ifRight: (_) => Either.right(null),
      );
    } catch (e) {
      return Either.left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getUserById(String id) async {
    try {
      final result = await datasource.getUserById(id);
      return result.fold(
        ifLeft: (error) => Either.left(error),
        ifRight: (data) {
          final user = UserMapper.fromJson(data as Map<String, dynamic>);
          return Either.right(user);
        },
      );
    } catch (e) {
      return Either.left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<UserEntity>>> getAllUsers() async {
    try {
      final result = await datasource.getAllUsers();
      return result.fold(
        ifLeft: (error) => Either.left(error),
        ifRight: (data) {
          final users = (data as List)
              .map((item) => UserMapper.fromJson(item as Map<String, dynamic>))
              .toList();
          return Either.right(users);
        },
      );
    } catch (e) {
      return Either.left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateUser(UserEntity user) async {
    try {
      final result = await datasource.updateUser(user);
      return result.fold(
        ifLeft: (error) => Either.left(error),
        ifRight: (_) => Either.right(null),
      );
    } catch (e) {
      return Either.left(DatabaseFailure(e.toString()));
    }
  }
}
