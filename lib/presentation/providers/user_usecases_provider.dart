import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:prueba_tecnica/domain/domain.dart';
import 'user_repository_provider.dart';

final getAllUsersUseCaseProvider = Provider((ref) {
  final repository = ref.watch(userRepositoryProvider);
  return GetAllUsersUseCase(repository);
});

final createUserUseCaseProvider = Provider((ref) {
  final repository = ref.watch(userRepositoryProvider);
  return CreateUserUseCase(repository);
});

final updateUserUseCaseProvider = Provider((ref) {
  final repository = ref.watch(userRepositoryProvider);
  return UpdateUserUseCase(repository);
});

final deleteUserUseCaseProvider = Provider((ref) {
  final repository = ref.watch(userRepositoryProvider);
  return DeleteUserUseCase(repository);
});

final getUserByIdUseCaseProvider = Provider((ref) {
  final repository = ref.watch(userRepositoryProvider);
  return GetUserByIdUseCase(repository);
});
