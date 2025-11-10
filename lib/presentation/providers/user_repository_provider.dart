import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:prueba_tecnica/domain/repositories/user_repository.dart';
import 'package:prueba_tecnica/infrastructure/datasources/sqlite_datasource.dart';
import 'package:prueba_tecnica/infrastructure/repositories/user_repository_impl.dart';

final userRepositoryProvider = Provider<UserRepository>((ref) {
  final datasource = SqliteDatasource();
  return UserRepositoryImpl(datasource: datasource);
});
