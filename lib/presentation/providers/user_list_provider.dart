import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:prueba_tecnica/domain/entities/user_entity.dart';
import 'user_usecases_provider.dart';

final userListProvider =
    AsyncNotifierProvider<UserListNotifier, List<UserEntity>>(() {
      return UserListNotifier();
    });

class UserListNotifier extends AsyncNotifier<List<UserEntity>> {
  @override
  Future<List<UserEntity>> build() async {
    return _loadUsers();
  }

  Future<List<UserEntity>> _loadUsers() async {
    final getAllUsers = ref.read(getAllUsersUseCaseProvider);
    final result = await getAllUsers();
    return result.fold(
      ifLeft: (failure) => throw failure,
      ifRight: (users) => users,
    );
  }

  Future<void> createUser(UserEntity user) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final createUser = ref.read(createUserUseCaseProvider);
      final result = await createUser(user);
      return result.fold(
        ifLeft: (failure) => throw failure,
        ifRight: (_) => _loadUsers(),
      );
    });
  }

  Future<void> updateUser(UserEntity user) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final updateUser = ref.read(updateUserUseCaseProvider);
      final result = await updateUser(user);
      return result.fold(
        ifLeft: (failure) => throw failure,
        ifRight: (_) => _loadUsers(),
      );
    });
  }

  Future<void> deleteUser(String id) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final deleteUser = ref.read(deleteUserUseCaseProvider);
      final result = await deleteUser(id);
      return result.fold(
        ifLeft: (failure) => throw failure,
        ifRight: (_) => _loadUsers(),
      );
    });
  }

  Future<UserEntity?> getUserById(String id) async {
    final getUserById = ref.read(getUserByIdUseCaseProvider);
    final result = await getUserById(id);
    return result.fold(
      ifLeft: (failure) => throw failure,
      ifRight: (user) => user,
    );
  }
}
